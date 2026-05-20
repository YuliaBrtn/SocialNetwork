<%@ page import="com.socialnetwork.model.Post" %>
<%@ page import="com.socialnetwork.model.User" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    User profileUser = (User) request.getAttribute("profileUser");
    List<Post> userPosts = (List<Post>) request.getAttribute("userPosts");
    List<User> userFriends = (List<User>) request.getAttribute("userFriends");
    String friendshipStatus = (String) request.getAttribute("friendshipStatus");
    boolean isCurrentUser = (boolean) request.getAttribute("isCurrentUser");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Профиль: <%= profileUser.getFirstName() %> <%= profileUser.getLastName() %></title>
    <style>
        body { font-family: Arial; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 0 auto; }
        .header { background: #1877f2; color: white; padding: 15px; border-radius: 10px; margin-bottom: 20px; }
        .header a { color: white; margin-left: 15px; text-decoration: none; }
        .profile-card { background: white; padding: 25px; border-radius: 10px; margin-bottom: 20px; }
        .profile-field { margin: 15px 0; padding: 10px; border-bottom: 1px solid #eee; }
        .field-label { font-weight: bold; color: #1877f2; }
        .post { background: white; padding: 15px; border-radius: 10px; margin-bottom: 15px; }
        .post-date { font-size: 12px; color: #65676b; margin-bottom: 10px; }
        .friends-section { background: white; padding: 15px; border-radius: 10px; margin-bottom: 20px; }
        .friends-list { display: flex; flex-wrap: wrap; gap: 10px; margin-top: 10px; }
        .friend-card { background: #f0f2f5; padding: 8px 15px; border-radius: 20px; }
        .friend-card a { text-decoration: none; color: #1877f2; }
        .btn { background: #1877f2; color: white; border: none; padding: 8px 16px; border-radius: 6px; cursor: pointer; text-decoration: none; display: inline-block; }
        .btn-gray { background: #65676b; }
        .btn-red { background: #e74c3c; }
        .back-link { margin-top: 20px; display: inline-block; }
        .section-title { margin-bottom: 10px; color: #1877f2; font-weight: bold; }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <span>📱 Классическая соцсеть</span>
        <a href="feed">🏠 Лента</a>
        <a href="profile">👤 Профиль</a>
        <a href="friends">👥 Друзья</a>
        <a href="logout">🚪 Выйти</a>
    </div>

    <div class="profile-card">
        <h2><%= profileUser.getFirstName() %> <%= profileUser.getLastName() %></h2>
        <div class="profile-field">
            <div class="field-label">О себе</div>
            <div class="field-value"><%= profileUser.getBio() != null ? profileUser.getBio() : "Не указано" %></div>
        </div>

        <div style="margin-top: 20px;">
            <% if (!isCurrentUser) {
                if (friendshipStatus == null) { %>
                    <form method="post" action="friends" style="display:inline;">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="friendId" value="<%= profileUser.getId() %>">
                        <button type="submit" class="btn">➕ Добавить в друзья</button>
                    </form>
                <% } else if ("PENDING".equals(friendshipStatus)) { %>
                    <button class="btn-gray" disabled>⏳ Запрос отправлен</button>
                <% } else if ("ACCEPTED".equals(friendshipStatus)) { %>
                    <form method="post" action="friends" style="display:inline;">
                        <input type="hidden" name="action" value="remove">
                        <input type="hidden" name="friendId" value="<%= profileUser.getId() %>">
                        <button type="submit" class="btn-red">❌ Удалить из друзей</button>
                    </form>
                <% }
            } %>
        </div>
    </div>

    <!-- Список друзей пользователя -->
    <div class="friends-section">
        <div class="section-title">👥 Друзья (<%= userFriends != null ? userFriends.size() : 0 %>)</div>
        <div class="friends-list">
            <%
                if (userFriends == null || userFriends.isEmpty()) {
            %>
                <span>У пользователя пока нет друзей</span>
            <%
                } else {
                    for (User friend : userFriends) {
            %>
                <div class="friend-card">
                    <a href="user?id=<%= friend.getId() %>">
                        <%= friend.getFirstName() %> <%= friend.getLastName() %>
                    </a>
                </div>
            <%
                    }
                }
            %>
        </div>
    </div>

    <h3>📝 Посты пользователя</h3>
    <%
        if (userPosts == null || userPosts.isEmpty()) {
    %>
        <p>У пользователя пока нет постов.</p>
    <%
        } else {
            for (Post post : userPosts) {
    %>
        <div class="post">
            <div class="post-date"><%= post.getCreatedAt() %></div>
            <div><%= post.getContent() %></div>
        </div>
    <%
            }
        }
    %>

    <a href="feed" class="back-link">← Назад к ленте</a>
</div>
</body>
</html>