package com.example.movierental.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {
    private static final String URL = "jdbc:mysql://localhost:3306/moviedb"; // your DB name
    private static final String USER = "root"; // your DB username
    private static final String PASSWORD = "root"; // your DB password

    public static Connection getConnection() {
        Connection conn = null;
        try {
            // Load JDBC driver (optional for newer JDBC versions)
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}
