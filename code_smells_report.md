
# Code Smell Analysis Report

**Date**: 2025-12-28
**Scope**: Hotel Management System Source Code (Initial State)
**Reference**: [Refactoring Guru - Code Smells](https://refactoring.guru/refactoring/smells)

This report details the code smells identified in the legacy codebase. Each smell is analyzed for its severity, rationale, impact, and includes specific code examples from the project.

---

## 1. Dispensables: Duplicate Code
*Code that appears in multiple places and performs the exact same function.*

> **Severity**: **CRITICAL**

### Rationale
Duplication violates the **DRY (Don't Repeat Yourself)** principle. It acts as a force multiplier for maintenance work; a single logic change requires updates in N locations, increasing the probability of bugs.

### Impact
In this project, the database connection logic was duplicated in **every single source file** (10+ files).
-   **Maintenance Nightmare**: Changing the database password or URL required finding and editing 12 separate files.
-   **Inconsistency**: Some files used `java.sql.Connection` while others used fully qualified names, leading to messy imports.

### Code Example (From `SignIn.java`, `Signup.java`, `ManageRoom.java`, etc.)
The following block was copy-pasted into every method requiring DB access:
```java
// REPEATED 50+ TIMES ACROSS THE PROJECT
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel", "root", "Sudhir@123");
    // ... query execution
} catch (Exception e) { ... }
```

---

## 2. General Quality: Swallowed Exceptions
*Catching exceptions but doing nothing with them.*

> **Severity**: **HIGH**

### Rationale
Exceptions represent runtime errors that need attention. Silencing them hides critical failures from both the user and the developer, making debugging impossible.

### Impact
-   **Silent Failures**: If the database was down, the application would simply do nothing when a button was clicked. The user received no feedback.
-   **Debugging Difficulty**: Developers have no stack trace or error message to diagnose issues.

### Code Example (From `ManageRoom.java`)
```java
try {
    // ... complex SQL logic
} catch (ClassNotFoundException | SQLException ex) {
    // EMPTY BLOCK - The error is completely ignored!
}
```

---

## 3. Bloaters: Large Class & God Object
*Classes that handle too many responsibilities.*

> **Severity**: **MEDIUM**

### Rationale
The **Single Responsibility Principle (SRP)** states a class should have one reason to change. In this project, classes like `CustomerCheckIn` handle:
1.  **Presentation**: Swing UI layout and styling.
2.  **Interaction**: Event handling for buttons/tables.
3.  **Persistence**: Low-level JDBC SQL queries.

### Impact
-   **Rigidity**: Changing the UI requires opening a file full of SQL components.
-   **Testability**: You cannot test the business logic (e.g., room booking rules) without spinning up the entire GUI.

### Code Example (From `CustomerCheckIn.java`)
A single file contains 600+ lines mixing UI initialization and raw SQL:
```java
public class CustomerCheckIn extends javax.swing.JFrame {
    // UI Code
    initComponents();
    
    // Business Logic mixed with SQL
    public void roomDetails() {
         pst = con.prepareStatement("select * from room where...");
    }
}
```

---

## 4. Dispensables: Dead Code
*Usage of code that serves no purpose in the production application.*

> **Severity**: **LOW** (Cleanliness)

### Rationale
Dead code adds cognitive load to the developer reading the file. It creates confusion about how the class is intended to be used.

### Impact
Every class had a `main` method, implying they could all be run independently, which is false—they depend on state passed from the login flow or previous screens. It also creates a false sense of entry points.

### Code Example (From `Admin.java`, `ManageRoom.java`, etc.)
```java
// NetBeans generated main method in a child window
public static void main(String args[]) {
    java.awt.EventQueue.invokeLater(new Runnable() {
        public void run() {
            new Admin().setVisible(true);
        }
    });
}
```

---

## 5. Change Preventers: Shotgun Surgery
*Making a single concept change requires small edits to many different classes.*

> **Severity**: **MEDIUM**

### Rationale
Ideally, a change to a single concept (like the Schema of the "Customer" table) should be isolated. Here, because SQL is embedded in UI code, a schema change requires "shotgunning" edits across the entire UI layer.

### Impact
Modifying a column name in the database (e.g., changing `status` to `current_status`) would break `CustomerCheckIn`, `CustomerCheckOut`, `ManageRoom`, and `CustomerDetailsBill`, requiring manual searches through string literals.

### Code Example
Strings scattered across files:
-   `ManageRoom.java`: `"select * from room"`
-   `CustomerCheckIn.java`: `"update room set status='Booked'"`
-   `CustomerCheckOut.java`: `"update room set status='Not Booked'"`

---

## 6. Couplers: Inappropriate Intimacy
*Classes that know too much about the internal details of other classes (or systems).*

> **Severity**: **MEDIUM**

### Rationale
The UI classes are intimately familiar with the Database driver implementation. They know the driver class name string and the specific URL format.

### Impact
If you wanted to switch from MySQL to PostgreSQL, or use a connection pool (like HikariCP), you would have to rewrite every UI class because they are hard-coupled to `DriverManager`.

### Code Example
```java
// Checks explicit driver implementation details
Class.forName("com.mysql.cj.jdbc.Driver"); 
```
