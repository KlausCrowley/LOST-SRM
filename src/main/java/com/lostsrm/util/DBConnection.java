package com.lostsrm.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/lost_srm?useSSL=false&serverTimezone=UTC";
    // --- IMPORTANT: EDIT YOUR USERNAME AND PASSWORD HERE ---
    private static final String USER = "root";
    private static final String PASSWORD = "1234"; // Make sure this is your correct MySQL password
    // ----------------------------------------------------
    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName(DRIVER);
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return conn;
    }
}