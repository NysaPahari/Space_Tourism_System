SET DEFINE OFF;
CONNECT appuser/appuser123@//localhost/XEPDB1;
ALTER SESSION SET NLS_DATE_FORMAT='YYYY-MM-DD';

-- ============================================
-- 1. INSERT SPACE AGENCIES
-- ============================================
INSERT INTO space_agencies (AgencyID, AgencyName, HQ_Location, Contact, ExperienceYears)
VALUES ('AG_SPX', 'SpaceX', 'Hawthorne, USA', 'launch@spacex.com', 22);

INSERT INTO space_agencies (AgencyID, AgencyName, HQ_Location, Contact, ExperienceYears)
VALUES ('AG_ISRO', 'ISRO', 'Bengaluru, India', 'connect@isro.gov.in', 54);

INSERT INTO space_agencies (AgencyID, AgencyName, HQ_Location, Contact, ExperienceYears)
VALUES ('AG_BO', 'Blue Origin', 'Kent, USA', 'sales@blueorigin.com', 23);

INSERT INTO space_agencies (AgencyID, AgencyName, HQ_Location, Contact, ExperienceYears)
VALUES ('AG_VG', 'Virgin Galactic', 'Mojave, USA', 'fly@virgingalactic.com', 19);

INSERT INTO space_agencies (AgencyID, AgencyName, HQ_Location, Contact, ExperienceYears)
VALUES ('AG_ESA', 'European Space Agency', 'Paris, France', 'contact@esa.int', 48);

INSERT INTO space_agencies (AgencyID, AgencyName, HQ_Location, Contact, ExperienceYears)
VALUES ('AG_AXIOM', 'Axiom Space', 'Houston, USA', 'info@axiomspace.com', 8);

INSERT INTO space_agencies (AgencyID, AgencyName, HQ_Location, Contact, ExperienceYears)
VALUES ('AG_ROCK', 'Rocket Lab', 'Long Beach, USA', 'sales@rocketlabusa.com', 17);

COMMIT;

-- ============================================
-- 2. INSERT INSTRUCTORS
-- ============================================
INSERT INTO instructors (InstructorID, Name, Specialization, YearsOfExperience)
VALUES ('INST_001', 'Cmdr. Chris Hadfield', 'Zero-G Adaptation', 30);

INSERT INTO instructors (InstructorID, Name, Specialization, YearsOfExperience)
VALUES ('INST_002', 'Sarah Connor', 'Survival and Emergency Protocols', 15);

INSERT INTO instructors (InstructorID, Name, Specialization, YearsOfExperience)
VALUES ('INST_003', 'Dr. Rakesh Sharma', 'Orbital Mechanics and Yoga', 35);

INSERT INTO instructors (InstructorID, Name, Specialization, YearsOfExperience)
VALUES ('INST_004', 'Peggy Whitson', 'Long-duration Habitation', 25);

INSERT INTO instructors (InstructorID, Name, Specialization, YearsOfExperience)
VALUES ('INST_005', 'Mae Jemison', 'Bio-Medical Protocols', 20);

INSERT INTO instructors (InstructorID, Name, Specialization, YearsOfExperience)
VALUES ('INST_006', 'Yuri Malenchenko', 'Docking Maneuvers', 28);

INSERT INTO instructors (InstructorID, Name, Specialization, YearsOfExperience)
VALUES ('INST_007', 'Ellen Ripley', 'Xenobiology Defense', 12);

COMMIT;

-- ============================================
-- 3. INSERT CUSTOMERS
-- ============================================
INSERT INTO customers (CustomerID, Name, Email, Phone, DOB, MedicalStatus, EmergencyContact, MedicalClearanceDoc, TravelInsuranceDetails)
VALUES ('CUST_101', 'Arjun Reddy', 'arjun.r@bits-pilani.ac.in', '+91-9876543210', TO_DATE('2002-05-15', 'YYYY-MM-DD'), 'Fit - Minor Myopia', 'Preeti Reddy', 'DOC_MED_8892', 'INS_POL_AIG_99');

INSERT INTO customers (CustomerID, Name, Email, Phone, DOB, MedicalStatus, EmergencyContact, MedicalClearanceDoc, TravelInsuranceDetails)
VALUES ('CUST_102', 'Elon Musk', 'elon@x.com', '+1-555-0199', TO_DATE('1971-06-28', 'YYYY-MM-DD'), 'Excellent', 'Kimbal Musk', 'DOC_MED_1122', 'INS_POL_AXA_01');

INSERT INTO customers (CustomerID, Name, Email, Phone, DOB, MedicalStatus, EmergencyContact, MedicalClearanceDoc, TravelInsuranceDetails)
VALUES ('CUST_103', 'Riya Sen', 'riya.sen@example.com', '+91-9123456789', TO_DATE('1995-11-20', 'YYYY-MM-DD'), 'Pending Cardiac Review', 'Amit Sen', NULL, 'INS_POL_TATA_77');

INSERT INTO customers (CustomerID, Name, Email, Phone, DOB, MedicalStatus, EmergencyContact, MedicalClearanceDoc, TravelInsuranceDetails)
VALUES ('CUST_201', 'Satoshi Nakamoto', 'bitcoin@crypto.ghost', '+81-000-111-2222', TO_DATE('1975-04-05', 'YYYY-MM-DD'), 'Fit', 'Hal Finney', 'DOC_MED_SATOSHI', 'INS_CRYPTO_SECURE');

INSERT INTO customers (CustomerID, Name, Email, Phone, DOB, MedicalStatus, EmergencyContact, MedicalClearanceDoc, TravelInsuranceDetails)
VALUES ('CUST_202', 'Robert Parr', 'bob.parr@super.net', '+1-555-HERO', TO_DATE('1980-08-15', 'YYYY-MM-DD'), 'Superhuman Strength', 'Helen Parr', 'DOC_MED_INC_01', 'INS_GOVT_COVER');

INSERT INTO customers (CustomerID, Name, Email, Phone, DOB, MedicalStatus, EmergencyContact, MedicalClearanceDoc, TravelInsuranceDetails)
VALUES ('CUST_203', 'Helen Parr', 'helen.parr@super.net', '+1-555-HERO', TO_DATE('1982-03-12', 'YYYY-MM-DD'), 'Excellent Flexibility', 'Lucius Best', 'DOC_MED_INC_02', 'INS_GOVT_COVER');

INSERT INTO customers (CustomerID, Name, Email, Phone, DOB, MedicalStatus, EmergencyContact, MedicalClearanceDoc, TravelInsuranceDetails)
VALUES ('CUST_204', 'Dr. Sheldon Cooper', 'sheldon@caltech.edu', '+1-626-555-7392', TO_DATE('1980-02-26', 'YYYY-MM-DD'), 'Asthma and Vertigo', 'Amy Farrah Fowler', NULL, 'INS_UNI_POLICY');

INSERT INTO customers (CustomerID, Name, Email, Phone, DOB, MedicalStatus, EmergencyContact, MedicalClearanceDoc, TravelInsuranceDetails)
VALUES ('CUST_205', 'Grace Hopper', 'grace@navy.mil', '+1-202-555-0100', TO_DATE('1955-12-09', 'YYYY-MM-DD'), 'Fit for Age', 'US Navy Command', 'DOC_MED_NAVY', 'INS_VETERAN_01');

COMMIT;

-- ============================================
-- 4. INSERT TRAVEL PACKAGES
-- ============================================
INSERT INTO travel_packages (PackageID, PackageName, Destination, Duration, Cost, AgencyID, MaxSeats, GroupType, PromotionDetails)
VALUES ('PKG_MARS_01', 'Red Planet Pioneer', 'Mars Colony', 180, 4500000.00, 'AG_SPX', 10, 'Expedition', 'Includes return trip guarantee');

INSERT INTO travel_packages (PackageID, PackageName, Destination, Duration, Cost, AgencyID, MaxSeats, GroupType, PromotionDetails)
VALUES ('PKG_MOON_01', 'Lunar Gateway Weekend', 'Moon Orbit', 3, 150000.00, 'AG_ISRO', 50, 'Tourism', 'Gaganyaan module experience included');

INSERT INTO travel_packages (PackageID, PackageName, Destination, Duration, Cost, AgencyID, MaxSeats, GroupType, PromotionDetails)
VALUES ('PKG_ORB_01', 'Kármán Line Hop', 'Sub-Orbital', 0.5, 25000.00, 'AG_BO', 6, 'Luxury', 'Champagne at zero gravity');

INSERT INTO travel_packages (PackageID, PackageName, Destination, Duration, Cost, AgencyID, MaxSeats, GroupType, PromotionDetails)
VALUES ('PKG_ISS_LUX', 'ISS Luxury Suite', 'Low Earth Orbit', 10, 55000000.00, 'AG_AXIOM', 4, 'Luxury', 'Includes Michelin star space-food');

INSERT INTO travel_packages (PackageID, PackageName, Destination, Duration, Cost, AgencyID, MaxSeats, GroupType, PromotionDetails)
VALUES ('PKG_TITAN_EXP', 'Titan Methane Lakes', 'Saturn System', 730, 8500000.00, 'AG_ESA', 8, 'Research', 'Govt Grants Available');

INSERT INTO travel_packages (PackageID, PackageName, Destination, Duration, Cost, AgencyID, MaxSeats, GroupType, PromotionDetails)
VALUES ('PKG_CARGO_ALONG', 'Photon Satellite Launch', 'Polar Orbit', 1, 15000.00, 'AG_ROCK', 2, 'Adventure', 'High G-Force Warning');

COMMIT;

-- ============================================
-- 5. INSERT EXPERIENCES
-- ============================================
INSERT INTO experiences (ExperienceID, ExperienceName, Description, EligibilityRequirement, IsOptional, AgeRestriction, HealthRestriction, AddOnDetails, PackageID, InstructorID)
VALUES ('EXP_001', 'Rover Driving 101', 'Learn to drive the pressurized rover', 'Valid Drivers License', '1', '18+', 'No Motion Sickness', 'Includes digital certification', 'PKG_MARS_01', 'INST_002');

INSERT INTO experiences (ExperienceID, ExperienceName, Description, EligibilityRequirement, IsOptional, AgeRestriction, HealthRestriction, AddOnDetails, PackageID, InstructorID)
VALUES ('EXP_002', 'Orbital Sunrise Yoga', '90 minutes of yoga while orbiting Earth', 'Basic Flexibility', '0', '16+', 'None', 'Yoga mats provided', 'PKG_MOON_01', 'INST_003');

INSERT INTO experiences (ExperienceID, ExperienceName, Description, EligibilityRequirement, IsOptional, AgeRestriction, HealthRestriction, AddOnDetails, PackageID, InstructorID)
VALUES ('EXP_003', 'G-Force Simulation', 'High G training in centrifuge', 'None', '0', '21+', 'Normal Blood Pressure', 'Required before launch', 'PKG_ORB_01', 'INST_001');

INSERT INTO experiences (ExperienceID, ExperienceName, Description, EligibilityRequirement, IsOptional, AgeRestriction, HealthRestriction, AddOnDetails, PackageID, InstructorID)
VALUES ('EXP_ISS_01', 'Zero-G Mixology', 'Learn to make cocktails in space', '21+', '1', '21+', 'None', 'Alcohol-free options available', 'PKG_ISS_LUX', 'INST_001');

INSERT INTO experiences (ExperienceID, ExperienceName, Description, EligibilityRequirement, IsOptional, AgeRestriction, HealthRestriction, AddOnDetails, PackageID, InstructorID)
VALUES ('EXP_TITAN_01', 'Cryo-Sleep Orientation', 'Training for induced hibernation', 'Psychological Clearance', '0', '25+', 'No Heart Conditions', 'Mandatory for 2-year trip', 'PKG_TITAN_EXP', 'INST_005');

INSERT INTO experiences (ExperienceID, ExperienceName, Description, EligibilityRequirement, IsOptional, AgeRestriction, HealthRestriction, AddOnDetails, PackageID, InstructorID)
VALUES ('EXP_TITAN_02', 'Methane Lake Drilling', 'Operate heavy machinery on Titan', 'Geology Degree', '0', '21+', 'Physical Stamina', 'Hazard pay included', 'PKG_TITAN_EXP', 'INST_004');

INSERT INTO experiences (ExperienceID, ExperienceName, Description, EligibilityRequirement, IsOptional, AgeRestriction, HealthRestriction, AddOnDetails, PackageID, InstructorID)
VALUES ('EXP_ROCK_01', 'Emergency Ejection Drill', 'Practice manual capsule ejection', 'None', '0', '18+', 'Spinal Health Check', 'Parachute training included', 'PKG_CARGO_ALONG', 'INST_007');

COMMIT;

-- ============================================
-- 6. INSERT BOOKINGS
-- ============================================
INSERT INTO bookings (BookingID, BookingDate, Status, PaymentStatus, CustomerID, PackageID, MedicalCleared, InsuranceVerified, CancelledBy, CancelledDate, RefundAmount, RefundProcessedDate)
VALUES ('BK_2025_001', TRUNC(SYSDATE-30), 'READY FOR TRAVEL', 'PAID', 'CUST_101', 'PKG_MOON_01', '1', '1', NULL, NULL, 0, NULL);

INSERT INTO bookings (BookingID, BookingDate, Status, PaymentStatus, CustomerID, PackageID, MedicalCleared, InsuranceVerified, CancelledBy, CancelledDate, RefundAmount, RefundProcessedDate)
VALUES ('BK_2025_002', TRUNC(SYSDATE-5), 'PENDING', 'PARTIAL', 'CUST_103', 'PKG_MOON_01', '0', '1', NULL, NULL, 0, NULL);

INSERT INTO bookings (BookingID, BookingDate, Status, PaymentStatus, CustomerID, PackageID, MedicalCleared, InsuranceVerified, CancelledBy, CancelledDate, RefundAmount, RefundProcessedDate)
VALUES ('BK_2025_003', TRUNC(SYSDATE-60), 'REFUNDED', 'REFUNDED', 'CUST_102', 'PKG_ORB_01', '1', '1', 'CUSTOMER', TRUNC(SYSDATE-10), 25000.00, TRUNC(SYSDATE-9));

INSERT INTO bookings (BookingID, BookingDate, Status, PaymentStatus, CustomerID, PackageID, MedicalCleared, InsuranceVerified, CancelledBy, CancelledDate, RefundAmount, RefundProcessedDate)
VALUES ('BK_2025_100', TRUNC(SYSDATE-20), 'PENDING', 'PAID', 'CUST_201', 'PKG_ISS_LUX', '1', '1', NULL, NULL, 0, NULL);

INSERT INTO bookings (BookingID, BookingDate, Status, PaymentStatus, CustomerID, PackageID, MedicalCleared, InsuranceVerified, CancelledBy, CancelledDate, RefundAmount, RefundProcessedDate)
VALUES ('BK_2025_101', TRUNC(SYSDATE-45), 'PENDING', 'PARTIAL', 'CUST_202', 'PKG_TITAN_EXP', '1', '1', NULL, NULL, 0, NULL);

INSERT INTO bookings (BookingID, BookingDate, Status, PaymentStatus, CustomerID, PackageID, MedicalCleared, InsuranceVerified, CancelledBy, CancelledDate, RefundAmount, RefundProcessedDate)
VALUES ('BK_2025_102', TRUNC(SYSDATE-45), 'PENDING', 'PARTIAL', 'CUST_203', 'PKG_TITAN_EXP', '1', '1', NULL, NULL, 0, NULL);

INSERT INTO bookings (BookingID, BookingDate, Status, PaymentStatus, CustomerID, PackageID, MedicalCleared, InsuranceVerified, CancelledBy, CancelledDate, RefundAmount, RefundProcessedDate)
VALUES ('BK_2025_103', TRUNC(SYSDATE-10), 'ON_HOLD', 'DEPOSIT', 'CUST_204', 'PKG_CARGO_ALONG', '0', '1', NULL, NULL, 0, NULL);

INSERT INTO bookings (BookingID, BookingDate, Status, PaymentStatus, CustomerID, PackageID, MedicalCleared, InsuranceVerified, CancelledBy, CancelledDate, RefundAmount, RefundProcessedDate)
VALUES ('BK_2025_104', TRUNC(SYSDATE-100), 'CANCELLED', 'PARTIAL_REFUND', 'CUST_205', 'PKG_MARS_01', '1', '1', 'CUSTOMER', TRUNC(SYSDATE-5), 500000.00, TRUNC(SYSDATE-2));

COMMIT;

-- ============================================
-- 7. INSERT PAYMENTS
-- ============================================
INSERT INTO payments (PaymentID, Amount, PaymentDate, Method, PaymentType, RefundReference, ProcessedBy, BookingID)
VALUES ('PAY_TXN_991', 150000.00, TRUNC(SYSDATE-29), 'UPI', 'FULL', NULL, 'SYS_AUTO', 'BK_2025_001');

INSERT INTO payments (PaymentID, Amount, PaymentDate, Method, PaymentType, RefundReference, ProcessedBy, BookingID)
VALUES ('PAY_TXN_992', 50000.00, TRUNC(SYSDATE-5), 'CREDIT_CARD', 'DEPOSIT', NULL, 'AGENT_007', 'BK_2025_002');

INSERT INTO payments (PaymentID, Amount, PaymentDate, Method, PaymentType, RefundReference, ProcessedBy, BookingID)
VALUES ('PAY_TXN_993', 25000.00, TRUNC(SYSDATE-9), 'BANK_TRANSFER', 'REFUND', 'REF_BK_2025_003', 'FINANCE_DEPT', 'BK_2025_003');

INSERT INTO payments (PaymentID, Amount, PaymentDate, Method, PaymentType, RefundReference, ProcessedBy, BookingID)
VALUES ('PAY_BTC_001', 55000000.00, TRUNC(SYSDATE-20), 'BITCOIN', 'FULL', NULL, 'AUTO_BLOCKCHAIN', 'BK_2025_100');

INSERT INTO payments (PaymentID, Amount, PaymentDate, Method, PaymentType, RefundReference, ProcessedBy, BookingID)
VALUES ('PAY_CC_111', 1000000.00, TRUNC(SYSDATE-45), 'CREDIT_CARD', 'DEPOSIT', NULL, 'AGENT_SMITH', 'BK_2025_101');

INSERT INTO payments (PaymentID, Amount, PaymentDate, Method, PaymentType, RefundReference, ProcessedBy, BookingID)
VALUES ('PAY_CC_112', 1000000.00, TRUNC(SYSDATE-45), 'CREDIT_CARD', 'DEPOSIT', NULL, 'AGENT_SMITH', 'BK_2025_102');

INSERT INTO payments (PaymentID, Amount, PaymentDate, Method, PaymentType, RefundReference, ProcessedBy, BookingID)
VALUES ('PAY_UNI_001', 5000.00, TRUNC(SYSDATE-10), 'GRANT_TRANSFER', 'DEPOSIT', NULL, 'BURSAR_OFFICE', 'BK_2025_103');

INSERT INTO payments (PaymentID, Amount, PaymentDate, Method, PaymentType, RefundReference, ProcessedBy, BookingID)
VALUES ('PAY_PEN_001', 4500000.00, TRUNC(SYSDATE-100), 'BANK_TRANSFER', 'FULL', NULL, 'AGENT_007', 'BK_2025_104');

INSERT INTO payments (PaymentID, Amount, PaymentDate, Method, PaymentType, RefundReference, ProcessedBy, BookingID)
VALUES ('PAY_RF_001', 500000.00, TRUNC(SYSDATE-2), 'BANK_TRANSFER', 'REFUND', 'REF_BK_2025_104', 'FINANCE_AUTO', 'BK_2025_104');

COMMIT;

EXIT;
