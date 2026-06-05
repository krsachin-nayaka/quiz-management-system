package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import database.DatabaseConnection;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.nio.charset.StandardCharsets;

public class User {
    private int id;
    private String username;
    private String password;
    private String email;
    private String role;
    private static final String SALT = "QuizAppSalt2024";

    public User() {}

    public User(String username, String password, String email, String role) {
        this.username = username;
        this.password = hashPassword(password);
        this.email = email;
        this.role = role;
    }

    private String hashPassword(String password) {
        try {
            String saltedPassword = password + SALT;
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(saltedPassword.getBytes(StandardCharsets.UTF_8));
            StringBuilder hexString = new StringBuilder();
            for (byte b : hash) {
                String hex = Integer.toHexString(0xff & b);
                if (hex.length() == 1) hexString.append('0');
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
    }

    public boolean save() throws SQLException {
        String sql = "INSERT INTO users (username, password, email, role) VALUES (?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            pstmt.setString(2, password); // Password is already hashed in constructor
            pstmt.setString(3, email);
            pstmt.setString(4, role);
            
            System.out.println("Saving user - Username: " + username + ", Role: " + role);
            System.out.println("Password hash being saved: " + password);
            
            int result = pstmt.executeUpdate();
            if (result > 0) {
                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        this.id = rs.getInt(1);
                    }
                }
                return true;
            }
            return false;
        }
    }

    public static User findByUsername(String username) throws SQLException {
        String sql = "SELECT * FROM users WHERE username = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setUsername(rs.getString("username"));
                    user.setPassword(rs.getString("password")); // Store the hashed password directly
                    user.setEmail(rs.getString("email"));
                    user.setRole(rs.getString("role"));
                    
                    System.out.println("Found user in database - Username: " + user.getUsername());
                    System.out.println("Stored password hash: " + user.getPassword());
                    
                    return user;
                }
            }
            return null;
        }
    }

    public static User authenticate(String username, String password) throws SQLException {
        User user = findByUsername(username);
        if (user != null) {
            // Hash the provided password and compare with stored hash
            String hashedInputPassword = user.hashPassword(password);
            System.out.println("Comparing passwords:");
            System.out.println("Input password hash: " + hashedInputPassword);
            System.out.println("Stored password hash: " + user.getPassword());
            
            if (hashedInputPassword.equals(user.getPassword())) {
                return user;
            }
        }
        return null;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { 
        // Only hash if it's not already hashed
        if (password != null && password.length() < 64) { // SHA-256 hashes are 64 characters
            this.password = hashPassword(password);
        } else {
            this.password = password;
        }
    }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
} 