package com.fashionstore.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = "jdbc:mysql://localhost:3306/fashion_store";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "priya@2004";

    private static Connection connection = null;

    private DBConnection() {
        // Prevent object creation
    }

    public static Connection getConnection() {

        try {

            if (connection == null || connection.isClosed()) {

                Class.forName("com.mysql.cj.jdbc.Driver");

                connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);

                System.out.println("Database Connection Successful");
            }

        } catch (ClassNotFoundException e) {

            System.out.println("MySQL JDBC Driver Not Found.");
            e.printStackTrace();

        } catch (SQLException e) {

            System.out.println("Unable to connect to the database.");
            e.printStackTrace();
        }

        return connection;
    }
}