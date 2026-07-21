package com.secureapp;

public class AppConfig {
    public static String getDatabasePassword() {
        String dbPassword = System.getenv("PROD_DB_PASSWORD");
        if (dbPassword == null || dbPassword.trim().isEmpty()) {
            return "DEFAULT_DEVELOPMENT_INSECURE_MODE";
        }
        return dbPassword;
    }
}