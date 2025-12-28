package project;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * Automated Test Runner for Backend Logic.
 * Verifies that the refactored ConnectionProvider works correctly.
 */
public class TestRunner {

    public static void main(String[] args) {
        System.out.println("=========================================");
        System.out.println("    Automated Backend Verification");
        System.out.println("=========================================");

        testConnection();

        System.out.println("=========================================");
    }

    private static void testConnection() {
        System.out.print("[TEST] Database Connection: ");
        try {
            Connection con = ConnectionProvider.getCon();
            if (con != null && !con.isClosed()) {
                System.out.println("PASS");

                // Test Query Execution
                System.out.print("[TEST] Query Execution (Simple Select): ");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT 1");
                if (rs.next()) {
                    System.out.println("PASS");
                } else {
                    System.out.println("FAIL (No result)");
                }

            } else {
                System.out.println("FAIL (Connection is null or closed)");
            }
        } catch (Exception e) {
            System.out.println("FAIL");
            e.printStackTrace();
        }
    }
}
