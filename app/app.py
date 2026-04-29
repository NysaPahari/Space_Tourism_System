import streamlit as st
import pandas as pd
import oracledb
import os
import time

# -----------------------
# DATABASE CONNECTION
# -----------------------
def get_connection():
    user = os.getenv("ORACLE_USER")
    password = os.getenv("ORACLE_PASSWORD")
    dsn = os.getenv("ORACLE_DSN")
    return oracledb.connect(user=user, password=password, dsn=dsn)

# -----------------------
# WAIT FOR DATABASE INITIALIZATION
# -----------------------
def check_db_ready():
    """Check if database tables are initialized."""
    try:
        conn = get_connection()
        cur = conn.cursor()
        cur.execute("SELECT COUNT(*) FROM user_tables WHERE table_name='CUSTOMERS'")
        result = cur.fetchone()
        cur.close()
        conn.close()
        
        if result and result[0] > 0:
            return True
    except Exception as e:
        pass
    
    return False

# -----------------------
# RUN QUERY AND GET DF
# -----------------------

def run_query(sql, params=None):
    conn = get_connection()
    cur = conn.cursor()
    if params:
        cur.execute(sql, params)
    else:
        cur.execute(sql)

    cols = [c[0] for c in cur.description]
    rows = cur.fetchall()
    df = pd.DataFrame(rows, columns=cols)

    cur.close()
    conn.close()
    return df
        

# -----------------------
# SIDEBAR
# -----------------------
st.sidebar.title("Space Travel Database")
menu = st.sidebar.radio(
    "Navigation",
    ["Dashboard", "View Tables", "Remaining Seats", "Run Custom SQL"]
)

st.sidebar.info("Connected to Oracle DB")

# Check if database is ready
if not st.session_state.get("db_ready", False):
    if check_db_ready():
        st.session_state.db_ready = True
        try:
            st.rerun()
        except AttributeError:
            st.experimental_rerun()
    else:
        st.info("⏳ Waiting for Oracle database to initialize. This typically takes 1-2 minutes on first startup.")
        st.warning("🔄 This page will automatically refresh every 5 seconds until the database is ready...")
        time.sleep(5)
        try:
            st.rerun()
        except AttributeError:
            st.experimental_rerun()


# ==========================================================================
# 1. DASHBOARD
# ==========================================================================
if menu == "Dashboard":
    st.title("Space Tourism Management System")
    st.subheader("Database Showcase GUI")

    st.markdown("""
    Welcome!  
    This interface demonstrates a **fully functional Oracle database system**
    built for managing **space travel bookings, customers, agencies, and experiences**.

    Use the sidebar to explore table data, query the DB, or run system functions.
    """)

    c1, c2, c3 = st.columns(3)

    with c1:
        df = run_query("SELECT COUNT(*) AS CNT FROM customers")
        st.metric("Total Customers", df['CNT'][0])

    with c2:
        df = run_query("SELECT COUNT(*) AS CNT FROM travel_packages")
        st.metric("Travel Packages", df['CNT'][0])

    with c3:
        df = run_query("SELECT COUNT(*) AS CNT FROM bookings")
        st.metric("Bookings", df['CNT'][0])

    st.markdown("---")
    st.markdown("### Quick Data Preview")

    preview_table = st.selectbox(
        "Select a table to preview",
        ["customers", "space_agencies", "travel_packages", "bookings", "experiences", "instructors", "payments"]
    )

    st.dataframe(run_query(f"SELECT * FROM {preview_table} FETCH FIRST 20 ROWS ONLY"))

# ==========================================================================
# 2. VIEW TABLES
# ==========================================================================
elif menu == "View Tables":
    st.title("View Tables")

    table = st.selectbox(
        "Choose a table",
        ["customers", "space_agencies", "travel_packages", "instructors", "experiences", "bookings", "payments"]
    )

    st.write(f"### Showing: `{table}`")
    st.dataframe(run_query(f"SELECT * FROM {table}"))

# ==========================================================================
# 3. REMAINING SEATS CHECKER (FUNCTION CALL)
# ==========================================================================
elif menu == "Remaining Seats":
    st.title("Remaining Seats Checker")

    # get package list
    packages = run_query("SELECT PackageID, PackageName FROM travel_packages")

    if len(packages) == 0:
        st.warning("No packages found in database.")
    else:
        pkg = st.selectbox("Select Package", packages["PACKAGEID"])

        if st.button("Check Remaining Seats"):
            df = run_query("SELECT get_remaining_seats(:id) AS REM FROM dual", {"id": pkg})
            st.success(f"Remaining Seats: {df['REM'][0]}")

# ==========================================================================
# 4. RUN CUSTOM SQL QUERY
# ==========================================================================
elif menu == "Run Custom SQL":
    st.title("Run SQL Query")

    st.markdown("Write a **SELECT query** below:")

    query = st.text_area("SQL Query", "SELECT * FROM customers")

    if st.button("Run"):
        try:
            df = run_query(query)
            st.dataframe(df)
        except Exception as e:
            st.error(f"Error: {e}")
