package com.socialnetwork.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // Читаем параметры из переменных окружения (или используем значения по умолчанию)
    private static final String URL = System.getenv().getOrDefault("DB_URL", "jdbc:postgresql://localhost:5432/classic_social_network");
    private static final String USER = System.getenv().getOrDefault("DB_USER", "postgres");
    private static final String PASSWORD = System.getenv().getOrDefault("DB_PASSWORD", "ybrtnsql07");

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            throw new SQLException("PostgreSQL Driver not found", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // Проверка подключения
    public static void main(String[] args) {
        try (Connection conn = getConnection()) {
            System.out.println("✅ Подключение к БД успешно!");
        } catch (SQLException e) {
            System.err.println("❌ Ошибка: " + e.getMessage());
        }
    }
}
