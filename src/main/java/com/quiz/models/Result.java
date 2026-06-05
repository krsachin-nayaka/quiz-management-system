package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import database.DatabaseConnection;

public class Result {
    private int id;
    private int studentId;
    private int quizId;
    private int score;
    private int totalQuestions;
    private String completedAt;
    private String studentName;
    private String quizTitle;

    public Result() {}

    public Result(int studentId, int quizId, int score, int totalQuestions) {
        this.studentId = studentId;
        this.quizId = quizId;
        this.score = score;
        this.totalQuestions = totalQuestions;
    }

    public boolean save() {
        String sql = "INSERT INTO results (student_id, quiz_id, score, total_questions) VALUES (?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            pstmt.setInt(1, studentId);
            pstmt.setInt(2, quizId);
            pstmt.setInt(3, score);
            pstmt.setInt(4, totalQuestions);
            
            int affectedRows = pstmt.executeUpdate();
            if (affectedRows > 0) {
                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        this.id = rs.getInt(1);
                        return true;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public static Result getResultById(int resultId) {
        String sql = "SELECT r.*, u.username as student_name, q.title as quiz_title " +
                    "FROM results r " +
                    "JOIN users u ON r.student_id = u.id " +
                    "JOIN quizzes q ON r.quiz_id = q.id " +
                    "WHERE r.id = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, resultId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                Result result = new Result();
                result.id = rs.getInt("id");
                result.studentId = rs.getInt("student_id");
                result.quizId = rs.getInt("quiz_id");
                result.score = rs.getInt("score");
                result.totalQuestions = rs.getInt("total_questions");
                result.completedAt = rs.getString("completed_at");
                result.studentName = rs.getString("student_name");
                result.quizTitle = rs.getString("quiz_title");
                return result;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public static List<Result> getResultsByStudent(int studentId) {
        List<Result> results = new ArrayList<>();
        String sql = "SELECT r.*, q.title as quiz_title FROM results r " +
                    "JOIN quizzes q ON r.quiz_id = q.id " +
                    "WHERE r.student_id = ? ORDER BY r.completed_at DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, studentId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Result result = new Result();
                result.id = rs.getInt("id");
                result.studentId = rs.getInt("student_id");
                result.quizId = rs.getInt("quiz_id");
                result.score = rs.getInt("score");
                result.totalQuestions = rs.getInt("total_questions");
                result.completedAt = rs.getString("completed_at");
                result.quizTitle = rs.getString("quiz_title");
                results.add(result);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return results;
    }

    public static List<Result> getResultsByQuiz(int quizId) {
        List<Result> results = new ArrayList<>();
        String sql = "SELECT r.*, u.username as student_name FROM results r " +
                    "JOIN users u ON r.student_id = u.id " +
                    "WHERE r.quiz_id = ? ORDER BY r.completed_at DESC";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, quizId);
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Result result = new Result();
                result.id = rs.getInt("id");
                result.studentId = rs.getInt("student_id");
                result.quizId = rs.getInt("quiz_id");
                result.score = rs.getInt("score");
                result.totalQuestions = rs.getInt("total_questions");
                result.completedAt = rs.getString("completed_at");
                result.studentName = rs.getString("student_name");
                results.add(result);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return results;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getStudentId() { return studentId; }
    public void setStudentId(int studentId) { this.studentId = studentId; }
    public int getQuizId() { return quizId; }
    public void setQuizId(int quizId) { this.quizId = quizId; }
    public int getScore() { return score; }
    public void setScore(int score) { this.score = score; }
    public int getTotalQuestions() { return totalQuestions; }
    public void setTotalQuestions(int totalQuestions) { this.totalQuestions = totalQuestions; }
    public String getCompletedAt() { return completedAt; }
    public void setCompletedAt(String completedAt) { this.completedAt = completedAt; }
    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }
    public String getQuizTitle() { return quizTitle; }
    public void setQuizTitle(String quizTitle) { this.quizTitle = quizTitle; }
} 