package utils;

public class ManualDatabaseInit {
    public static void main(String[] args) {
        System.out.println("Manually initializing database...");
        DatabaseInitializer.initialize();
        System.out.println("Database initialization completed!");
    }
} 