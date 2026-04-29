SET DEFINE OFF;
CONNECT appuser/appuser123@//localhost/XEPDB1;
CREATE TABLE customers (
    CustomerID VARCHAR2(50) PRIMARY KEY,
    Name VARCHAR2(100),
    Email VARCHAR2(150) UNIQUE,
    Phone VARCHAR2(20),
    DOB DATE,
    MedicalStatus VARCHAR2(200),
    EmergencyContact VARCHAR2(100),
    MedicalClearanceDoc VARCHAR2(200),
    TravelInsuranceDetails VARCHAR2(200)
);
/

CREATE TABLE space_agencies (
    AgencyID VARCHAR2(50) PRIMARY KEY,
    AgencyName VARCHAR2(150),
    HQ_Location VARCHAR2(150),
    Contact VARCHAR2(100),
    ExperienceYears NUMBER
);
/

CREATE TABLE travel_packages (
    PackageID VARCHAR2(50) PRIMARY KEY,
    PackageName VARCHAR2(150),
    Destination VARCHAR2(100),
    Duration NUMBER,
    Cost NUMBER(10,2),
    AgencyID VARCHAR2(50),
    MaxSeats NUMBER,
    GroupType VARCHAR2(50),
    PromotionDetails VARCHAR2(200),
    CONSTRAINT fk_packages_agency FOREIGN KEY (AgencyID) REFERENCES space_agencies(AgencyID)
);
/

CREATE TABLE instructors (
    InstructorID VARCHAR2(50) PRIMARY KEY,
    Name VARCHAR2(100),
    Specialization VARCHAR2(150),
    YearsOfExperience NUMBER
);
/

CREATE TABLE experiences (
    ExperienceID VARCHAR2(50) PRIMARY KEY,
    ExperienceName VARCHAR2(150),
    Description VARCHAR2(500),
    EligibilityRequirement VARCHAR2(300),
    IsOptional CHAR(1),
    AgeRestriction VARCHAR2(100),
    HealthRestriction VARCHAR2(200),
    AddOnDetails VARCHAR2(300),
    PackageID VARCHAR2(50),
    InstructorID VARCHAR2(50),
    CONSTRAINT chk_experience_optional CHECK (IsOptional IN ('0','1')),
    CONSTRAINT fk_experience_package FOREIGN KEY (PackageID) REFERENCES travel_packages(PackageID),
    CONSTRAINT fk_experience_instructor FOREIGN KEY (InstructorID) REFERENCES instructors(InstructorID)
);
/

CREATE TABLE bookings (
    BookingID VARCHAR2(50) PRIMARY KEY,
    BookingDate DATE,
    Status VARCHAR2(50),
    PaymentStatus VARCHAR2(50),
    CustomerID VARCHAR2(50),
    PackageID VARCHAR2(50),
    MedicalCleared CHAR(1),
    InsuranceVerified CHAR(1),
    CancelledBy VARCHAR2(50),
    CancelledDate DATE,
    RefundAmount NUMBER(10,2),
    RefundProcessedDate DATE,
    CONSTRAINT fk_booking_customer FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID),
    CONSTRAINT fk_booking_package FOREIGN KEY (PackageID) REFERENCES travel_packages(PackageID),
    CONSTRAINT chk_medic_clear CHECK (MedicalCleared IN ('0','1')),
    CONSTRAINT chk_ins_verified CHECK (InsuranceVerified IN ('0','1'))
);
/

CREATE TABLE payments (
    PaymentID VARCHAR2(50) PRIMARY KEY,
    Amount NUMBER(10,2),
    PaymentDate DATE,
    Method VARCHAR2(50),
    PaymentType VARCHAR2(50),
    RefundReference VARCHAR2(100),
    ProcessedBy VARCHAR2(100),
    BookingID VARCHAR2(50),
    CONSTRAINT fk_payment_booking FOREIGN KEY (BookingID) REFERENCES bookings(BookingID)
);
/

CREATE OR REPLACE TRIGGER trg_update_booking_status
BEFORE UPDATE ON bookings
FOR EACH ROW
BEGIN
    IF :NEW.MedicalCleared = '1'
       AND :NEW.InsuranceVerified = '1' THEN
        :NEW.Status := 'READY FOR TRAVEL';
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_prevent_overbooking
BEFORE INSERT ON bookings
FOR EACH ROW
DECLARE
    v_count NUMBER;
    v_max NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_count
    FROM bookings
    WHERE PackageID = :NEW.PackageID
      AND Status != 'CANCELLED';

    SELECT MaxSeats INTO v_max
    FROM travel_packages
    WHERE PackageID = :NEW.PackageID;

    IF v_count >= v_max THEN
        RAISE_APPLICATION_ERROR(-20001, 'Package is fully booked. Cannot add more bookings.');
    END IF;
END;
/

CREATE OR REPLACE PROCEDURE process_refund(
    p_booking_id IN VARCHAR2,
    p_amount IN NUMBER,
    p_processed_by IN VARCHAR2
)
AS
BEGIN
    UPDATE bookings
    SET RefundAmount = p_amount,
        RefundProcessedDate = SYSDATE,
        Status = 'REFUNDED'
    WHERE BookingID = p_booking_id;

    INSERT INTO payments (
        PaymentID, Amount, PaymentDate, Method, PaymentType,
        RefundReference, ProcessedBy, BookingID
    ) VALUES (
        'PAY_' || TO_CHAR(SYSDATE, 'YYYYMMDDHH24MISS'),
        p_amount,
        SYSDATE,
        'BANK',
        'REFUND',
        'REF_' || p_booking_id,
        p_processed_by,
        p_booking_id
    );

    COMMIT;
END;
/

CREATE OR REPLACE FUNCTION get_remaining_seats(p_package_id VARCHAR2)
RETURN NUMBER
AS
    v_max NUMBER;
    v_booked NUMBER;
BEGIN
    SELECT MaxSeats INTO v_max
    FROM travel_packages
    WHERE PackageID = p_package_id;

    SELECT COUNT(*) INTO v_booked
    FROM bookings
    WHERE PackageID = p_package_id
      AND Status != 'CANCELLED';

    RETURN v_max - v_booked;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
    WHEN OTHERS THEN
        RAISE;
END;
/
