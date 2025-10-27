package com.lostsrm.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/lost_srm?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "1234";
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    public static Connection getConnection() {
        Connection conn = null;
        try {
            System.out.println("DBConnection: Attempting to connect to database...");
            System.out.println("DBConnection: URL = " + URL);
            System.out.println("DBConnection: USER = " + USER);
            
            Class.forName(DRIVER);
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
            
            if (conn != null && !conn.isClosed()) {
                System.out.println("DBConnection: Database connection successful!");
            } else {
                System.out.println("DBConnection: Database connection failed - connection is null or closed");
            }
        } catch (ClassNotFoundException e) {
            System.err.println("DBConnection: MySQL Driver not found: " + e.getMessage());
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("DBConnection: SQL Exception: " + e.getMessage());
            System.err.println("DBConnection: Error Code: " + e.getErrorCode());
            System.err.println("DBConnection: SQL State: " + e.getSQLState());
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("DBConnection: General Exception: " + e.getMessage());
            e.printStackTrace();
        }
        return conn;
    }
}