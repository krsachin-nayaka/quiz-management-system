package database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.io.File;

public class DatabaseConnection {
    private static final String DB_URL = "jdbc:sqlite:quiz.db";
    
    static {
        try {
            // Load the SQLite JDBC driver
            Class.forName("org.sqlite.JDBC");
            
            // Create database file if it doesn't exist
            File dbFile = new File("quiz.db");
            if (!dbFile.exists()) {
                // Create the database file
                try (Connection conn = DriverManager.getConnection(DB_URL)) {
                    // Initialize the database schema
                    try (var stmt = conn.createStatement()) {
                        // Create users table
                        stmt.execute("""
                            CREATE TABLE IF NOT EXISTS users (
                                id INTEGER PRIMARY KEY AUTOINCREMENT,
                                username TEXT UNIQUE NOT NULL,
                                password TEXT NOT NULL,
                                email TEXT,
                                role TEXT NOT NULL,
                                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                            )
                        """);
                        
                        // Create quizzes table
                        stmt.execute("""
                            CREATE TABLE IF NOT EXISTS quizzes (
                                id INTEGER PRIMARY KEY AUTOINCREMENT,
                                title TEXT NOT NULL,
                                description TEXT,
                                teacher_id INTEGER NOT NULL,
                                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                FOREIGN KEY (teacher_id) REFERENCES users(id)
                            )
                        """);
                        
                        // Create questions table
                        stmt.execute("""
                            CREATE TABLE IF NOT EXISTS questions (
                                id INTEGER PRIMARY KEY AUTOINCREMENT,
                                quiz_id INTEGER NOT NULL,
                                question_text TEXT NOT NULL,
                                option_a TEXT NOT NULL,
                                option_b TEXT NOT NULL,
                                option_c TEXT NOT NULL,
                                option_d TEXT NOT NULL,
                                correct_answer TEXT NOT NULL,
                                FOREIGN KEY (quiz_id) REFERENCES quizzes(id)
                            )
                        """);
                        
                        // Create results table
                        stmt.execute("""
                            CREATE TABLE IF NOT EXISTS results (
                                id INTEGER PRIMARY KEY AUTOINCREMENT,
                                quiz_id INTEGER NOT NULL,
                                student_id INTEGER NOT NULL,
                                score INTEGER NOT NULL,
                                total_questions INTEGER NOT NULL,
                                completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                FOREIGN KEY (quiz_id) REFERENCES quizzes(id),
                                FOREIGN KEY (student_id) REFERENCES users(id)
                            )
                        """);
                    }
                }
            }
        } catch (ClassNotFoundException e) {
            System.err.println("SQLite JDBC driver not found: " + e.getMessage());
        } catch (SQLException e) {
            System.err.println("Error initializing database: " + e.getMessage());
        }
    }
    
    public static Connection getConnection() throws SQLException {
        try {
            return DriverManager.getConnection(DB_URL);
        } catch (SQLException e) {
            System.err.println("Error connecting to database: " + e.getMessage());
            throw e;
        }
    }
} 