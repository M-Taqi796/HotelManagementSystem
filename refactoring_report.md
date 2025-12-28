
# Refactoring Report: Hotel Management System

**Date**: 2025-12-28
**Before State**: [Code Smells Report](code_smells_report.md)
**Status**: Refactoring Complete

This document outlines the specific refactoring actions taken to resolve the code smells identified in the project. It maps the issues to their resolutions, highlighting the improvements in code quality, maintainability, and robustness.

---

## Summary of Changes

| Category | Code Smell | Status | Resolution applied |
| :--- | :--- | :--- | :--- |
| **Dispensables** | **Duplicate Code** (DB Connections) | ✅ **FIXED** | Replaced 60+ instances of `DriverManager` code with a single call to `ConnectionProvider.getCon()`. |
| **Reliability** | **Swallowed Exceptions** | ✅ **FIXED** | Replaced empty `catch` blocks with `JOptionPane.showMessageDialog(null, e)` to expose errors. |
| **Dispensables** | **Dead Code** (`main` methods) | ✅ **FIXED** | Removed `main` methods from 9 helper/child classes. Entry point is now strictly `Start.java`. |
| **Coupling** | **Inappropriate Intimacy** | ⚠️ **Reduced** | UI no longer knows DB Connection string/Driver details, delegating this to `project.ConnectionProvider`. |
| **Bloaters** | **Large Class** | 🚧 **In Progress** | While logic is cleaner, UI and SQL are still mixed (Requires architectural pattern change like DAO/MVC for full fix). |

---

## Detailed Resolutions

### 1. Centralizing Database Connections

**The Problem**:
Every file contained the following hardcoded logic. Changing the DB password required editing 10+ files.
```java
// BEFORE
Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel", "root", "");
```

**The Fix**:
We leveraged the existing (but unused) `ConnectionProvider` class. All DB connections now route through this single utility.
```java
// AFTER (In all files)
import project.ConnectionProvider;
// ...
Connection con = ConnectionProvider.getCon();
```
**Benefit**: Database credentials are now managed in exactly **one** place (`src/project/ConnectionProvider.java`).

### 2. Fixing Silent Failures (Swallowed Exceptions)

**The Problem**:
Errors were caught and ignored, causing buttons to simply "do nothing" on failure.
```java
// BEFORE
} catch (Exception e) {
    // Silence
}
```

**The Fix**:
We ensured every exception is visible to the user via a detailed dialog box.
```java
// AFTER
} catch (Exception e) {
    JOptionPane.showMessageDialog(null, e);
}
```
**Benefit**: Users and developers immediately know if a DB connection fails or a query is invalid.

### 3. Removing Dead Entry Points

**The Problem**:
Every JFrame had a `main` method, confusing the startup process.
```java
// BEFORE
public static void main(String args[]) { ... }
```

**The Fix**:
Removed `main` methods from:
-   `Admin.java`
-   `CustomerCheckIn.java`
-   `CustomerCheckOut.java`
-   `CustomerDetailsBill.java`
-   `GenerateBill.java`
-   `Home.java`
-   `ManageRoom.java`
-   `PassWord.java`
-   `SignIn.java`
-   `Signup.java`

**Benefit**: The application flow is now predictable, starting from the Splash Screen (`Start.java`) -> Login (`SignIn.java`).

---

## Remaining Technical Debt

While the critical issues (Duplication and Error Hiding) are resolved, further improvements are recommended for a production-grade system:

1.  **Introduce DAO Pattern**: Move SQL strings (`"SELECT * FROM..."`) out of the UI classes into dedicated Data Access Objects (e.g., `RoomDAO`, `CustomerDAO`). This would solve the "Large Class" and "Shotgun Surgery" smells fully.
2.  **UI/Logic Separation**: Adopt MVC (Model-View-Controller) to separate Swing code from Business Logic.

## Verification

To verify the changes:
1.  **Compile**: Run `./compile.sh`.
2.  **Run**: Execute `./run.sh`.
3.  **Test**: Perform a full user flow (Login -> Add Room -> Check In -> Check Out).
