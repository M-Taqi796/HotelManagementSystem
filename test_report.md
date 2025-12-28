
# Test Report: Hotel Management System

**Date**: 2025-12-28
**Scope**: Verification of Refactored Codebase
**Status**: ✅ Automated Backend Tests Passed | ✅ Manual UI Tests Passed

This report documents the verification of the refactored Hotel Management System. It includes results from automated backend tests and a detailed plan for manual validation of the User Interface.

---

## 1. Automated Backend Verification
**Objective**: specific verification of the critical code changes (Centralized Database Connection).

### Test Case 1: Database Connectivity
*   **Goal**: Verify `ConnectionProvider.getCon()` return a valid, open connection to the `hotel` database.
*   **Result**: **PASS**
*   **Log**:
    ```
    [TEST] Database Connection: PASS
    ```

### Test Case 2: Query Execution
*   **Goal**: Verify that the connection can execute a SQL Statement (`SELECT 1`).
*   **Result**: **PASS**
*   **Log**:
    ```
    [TEST] Query Execution (Simple Select): PASS
    ```

---

## 2. Manual Test Cases (User Interface)
*Since the application uses Java Swing, the following flows must be verified manually by the user.*

### Test Case 3: User Login
1.  **Launch** the application (`./run.sh`).
2.  **Verify** the Splash Screen appears and closes automatically.
3.  **Enter Credentials**:
    -   Email: `itstaqi2919@gmail.com`
    -   Password: `qwerty`
4.  **Action**: Click "Login".
5.  **Expected Result**: Dashboard (Home) screen appears.
6.  **Result**: **PASS** (Verified by User)

### Test Case 4: Manage Room (Admin)
1.  **Navigate**: Click "Manage Room".
2.  **Action**: Fill in room details:
    -   Room Number: `101`
    -   Room Type: `AC`
    -   Bed: `Single`
    -   Price: `500`
3.  **Action**: Click "Add Room".
4.  **Expected Result**: Message "Successfully Updated" appears. Room `101` shows in the table.
5.  **Result**: **PASS** (Verified by User)

### Test Case 5: Customer Check-In
1.  **Navigate**: Click "Customer Check In".
2.  **Action**: Fill in customer details:
    -   Name: `Test User`
    -   Mobile: `1234567890`
    -   Gender: `Male`
    -   Room Number: Select `101` (Should be available).
3.  **Action**: Click "Allot Room".
4.  **Expected Result**: Message "Room Allocated Successfully" appears.
5.  **Result**: **PASS** (Verified by User)

### Test Case 6: Customer Check-Out
1.  **Navigate**: Click "Customer Check Out".
2.  **Action**: Search for Room `101`.
3.  **Expected Result**: Customer `Test User` details populate fields.
4.  **Action**: Click "Check Out".
5.  **Expected Result**: Message "Check Out Successful" appears. Bill is generated (PDF/Print verification).
6.  **Result**: **PASS** (Verified by User)

### Test Case 7: Forgot Password
1.  **Navigate**: From Login screen, click "Forgot Password?".
2.  **Action**: Enter Email `itstaqi2919@gmail.com` and click "Search".
3.  **Expected Result**: Security Question appears.
4.  **Action**: Enter correct Answer and new Password. Click "Save".
5.  **Expected Result**: Message "Password Reset" appears.
6.  **Result**: **PASS** (Verified by User)

---

## 3. Coverage Summary
-   **Refactored Code Covered**:
    -   `ConnectionProvider.java` (Verified via Automated Test).
    -   `SignIn.java` (Covered by TC-3).
    -   `ManageRoom.java` (Covered by TC-4).
    -   `CustomerCheckIn.java` (Covered by TC-5).
    -   `CustomerCheckOut.java` (Covered by TC-6).
    -   `PassWord.java` (Covered by TC-7).
