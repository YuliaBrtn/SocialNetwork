package com.socialnetwork.dao;

import com.socialnetwork.model.Comment;
import com.socialnetwork.model.Post;
import com.socialnetwork.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PostDAO {

    // Создание поста
    public boolean createPost(Post post) {
        String sql = "INSERT INTO posts (user_id, content) VALUES (?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, post.getUserId());
            stmt.setString(2, post.getContent());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Получение всех постов пользователя
    public List<Post> getPostsByUser(int userId) {
        List<Post> posts = new ArrayList<>();
        String sql = "SELECT p.*, u.first_name, u.last_name FROM posts p " +
                "JOIN users u ON p.user_id = u.id " +
                "WHERE p.user_id = ? ORDER BY p.created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Post post = new Post();
                post.setId(rs.getInt("id"));
                post.setUserId(rs.getInt("user_id"));
                post.setContent(rs.getString("content"));
                post.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
                post.setAuthorName(rs.getString("first_name") + " " + rs.getString("last_name"));
                posts.add(post);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return posts;
    }

    // Лента постов от друзей
    public List<Post> getFeedForUser(int userId) {
        List<Post> feed = new ArrayList<>();
        String sql = "SELECT p.*, u.first_name, u.last_name FROM posts p " +
                "JOIN users u ON p.user_id = u.id " +
                "WHERE p.user_id IN (" +
                "    SELECT user_from FROM friendships WHERE user_to = ? AND status = 'ACCEPTED' " +
                "    UNION " +
                "    SELECT user_to FROM friendships WHERE user_from = ? AND status = 'ACCEPTED'" +
                ") OR p.user_id = ? " +
                "ORDER BY p.created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, userId);
            stmt.setInt(3, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Post post = new Post();
                post.setId(rs.getInt("id"));
                post.setUserId(rs.getInt("user_id"));
                post.setContent(rs.getString("content"));
                post.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
                post.setAuthorName(rs.getString("first_name") + " " + rs.getString("last_name"));
                feed.add(post);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feed;
    }

    // Лента постов от друзей С КОММЕНТАРИЯМИ
    public List<Post> getFeedForUserWithComments(int userId) {
        List<Post> feed = new ArrayList<>();
        String sql = "SELECT p.*, u.first_name, u.last_name FROM posts p " +
                "JOIN users u ON p.user_id = u.id " +
                "WHERE p.user_id IN (" +
                "    SELECT user_from FROM friendships WHERE user_to = ? AND status = 'ACCEPTED' " +
                "    UNION " +
                "    SELECT user_to FROM friendships WHERE user_from = ? AND status = 'ACCEPTED'" +
                ") OR p.user_id = ? " +
                "ORDER BY p.created_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, userId);
            stmt.setInt(3, userId);
            ResultSet rs = stmt.executeQuery();

            CommentDAO commentDAO = new CommentDAO();

            while (rs.next()) {
                Post post = new Post();
                post.setId(rs.getInt("id"));
                post.setUserId(rs.getInt("user_id"));
                post.setContent(rs.getString("content"));
                post.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
                post.setAuthorName(rs.getString("first_name") + " " + rs.getString("last_name"));

                List<Comment> comments = commentDAO.getCommentsByPost(post.getId());
                post.setComments(comments);
                post.setCommentCount(comments.size());

                feed.add(post);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return feed;
    }

    // Получить пост по ID
    public Post getPostById(int postId) {
        String sql = "SELECT p.*, u.first_name, u.last_name FROM posts p " +
                "JOIN users u ON p.user_id = u.id WHERE p.id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, postId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Post post = new Post();
                post.setId(rs.getInt("id"));
                post.setUserId(rs.getInt("user_id"));
                post.setContent(rs.getString("content"));
                post.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
                post.setAuthorName(rs.getString("first_name") + " " + rs.getString("last_name"));
                return post;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Удалить пост (только если пользователь — автор)
    public boolean deletePost(int postId, int userId) {
        String sql = "DELETE FROM posts WHERE id = ? AND user_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, postId);
            stmt.setInt(2, userId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}