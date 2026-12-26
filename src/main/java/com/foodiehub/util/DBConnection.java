package com.foodiehub.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * DBConnection class
 * ------------------
 * What it does: Opens a connection to the MySQL database using JDBC.
 * Why it is needed: Every DAO class calls DBConnection.getConnection()
 *                   instead of repeating database URL, username, and password.
 */
public class DBConnection {

    // Database connection details (you can change these if your MySQL setup is different)
    private static final String DEFAULT_URL =
            "jdbc:mysql://localhost:3306/foodiehub_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String DEFAULT_USER = "root";
    private static final String DEFAULT_PASSWORD = "kenzo@123";

    // Static block runs once when this class is loaded to register the MySQL JDBC driver
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL JDBC Driver not found. Check pom.xml dependencies.", e);
        }
    }

    // Returns a ready-to-use database connection
    public static Connection getConnection() throws SQLException {
        // Optional environment variables let you override credentials without changing code
        String url = getSetting("FOODIEHUB_DB_URL", DEFAULT_URL);
        String user = getSetting("FOODIEHUB_DB_USER", DEFAULT_USER);
        String password = getSetting("FOODIEHUB_DB_PASSWORD", DEFAULT_PASSWORD);

        return DriverManager.getConnection(url, user, password);
    }

    // Helper method: reads an environment variable if set, otherwise uses default value
    private static String getSetting(String key, String defaultValue) {
        String value = System.getenv(key);
        if (value == null || value.trim().isEmpty()) {
            return defaultValue;
        }
        return value;
    }
}
