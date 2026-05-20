package com.socialnetwork.dao;

import com.socialnetwork.model.User;
import com.socialnetwork.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FriendshipDAO {

    // Отправить запрос в друзья
    public boolean sendFriendRequest(int fromUserId, int toUserId) {
        String sql = "INSERT INTO friendships (user_from, user_to, status) VALUES (?, ?, 'PENDING') " +
                "ON CONFLICT (user_from, user_to) DO NOTHING";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, fromUserId);
            stmt.setInt(2, toUserId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Получить список друзей для текущего пользователя (принятые)
    public List<User> getFriends(int userId) {
        List<User> friends = new ArrayList<>();
        String sql = "SELECT u.* FROM users u WHERE u.id IN (" +
                "SELECT user_from FROM friendships WHERE user_to = ? AND status = 'ACCEPTED' " +
                "UNION SELECT user_to FROM friendships WHERE user_from = ? AND status = 'ACCEPTED')";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setLogin(rs.getString("login"));
                user.setEmail(rs.getString("email"));
                user.setFirstName(rs.getString("first_name"));
                user.setLastName(rs.getString("last_name"));
                user.setBio(rs.getString("bio"));
                user.setCreatedAt(rs.getTimestamp("created_at") != null ?
                        rs.getTimestamp("created_at").toLocalDateTime() : null);
                friends.add(user);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return friends;
    }

    // Получить список друзей для ЛЮБОГО пользователя по ID
    public List<User> getFriendsByUserId(int userId) {
        List<User> friends = new ArrayList<>();
        String sql = "SELECT u.* FROM users u WHERE u.id IN (" +
                "SELECT user_from FROM friendships WHERE user_to = ? AND status = 'ACCEPTED' " +
                "UNION SELECT user_to FROM friendships WHERE user_from = ? AND status = 'ACCEPTED')";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setLogin(rs.getString("login"));
                user.setFirstName(rs.getString("first_name"));
                user.setLastName(rs.getString("last_name"));
                friends.add(user);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return friends;
    }

    // Получить входящие запросы (PENDING)
    public List<User> getPendingRequests(int userId) {
        List<User> requests = new ArrayList<>();
        String sql = "SELECT u.* FROM users u " +
                "JOIN friendships f ON f.user_from = u.id " +
                "WHERE f.user_to = ? AND f.status = 'PENDING'";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setLogin(rs.getString("login"));
                user.setEmail(rs.getString("email"));
                user.setFirstName(rs.getString("first_name"));
                user.setLastName(rs.getString("last_name"));
                user.setBio(rs.getString("bio"));
                requests.add(user);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }

    // Принять запрос в друзья
    public boolean acceptRequest(int userId, int fromUserId) {
        String sql = "UPDATE friendships SET status = 'ACCEPTED' WHERE user_from = ? AND user_to = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, fromUserId);
            stmt.setInt(2, userId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Отклонить запрос
    public boolean declineRequest(int userId, int fromUserId) {
        String sql = "DELETE FROM friendships WHERE user_from = ? AND user_to = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, fromUserId);
            stmt.setInt(2, userId);
            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Удалить из друзей
    public void removeFriend(int userId, int friendId) {
        String sql = "DELETE FROM friendships WHERE (user_from = ? AND user_to = ?) OR (user_from = ? AND user_to = ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, friendId);
            stmt.setInt(3, friendId);
            stmt.setInt(4, userId);
            stmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Проверить статус дружбы между двумя пользователями
    public String getFriendshipStatus(int userId, int otherId) {
        String sql = "SELECT status FROM friendships WHERE (user_from = ? AND user_to = ?) OR (user_from = ? AND user_to = ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, userId);
            stmt.setInt(2, otherId);
            stmt.setInt(3, otherId);
            stmt.setInt(4, userId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getString("status");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Проверить, являются ли пользователи друзьями
    public boolean areFriends(int userId, int otherId) {
        String status = getFriendshipStatus(userId, otherId);
        return "ACCEPTED".equals(status);
    }

    // Проверить, есть ли уже отправленный запрос
    public boolean hasPendingRequest(int fromUserId, int toUserId) {
        String sql = "SELECT status FROM friendships WHERE user_from = ? AND user_to = ? AND status = 'PENDING'";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, fromUserId);
            stmt.setInt(2, toUserId);
            ResultSet rs = stmt.executeQuery();

            return rs.next();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}