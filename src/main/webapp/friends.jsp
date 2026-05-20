<%@ page import="com.socialnetwork.model.User" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<User> friends = (List<User>) request.getAttribute("friends");
    List<User> pendingRequests = (List<User>) request.getAttribute("pendingRequests");
    List<User> searchResults = (List<User>) request.getAttribute("searchResults");
    String searchQuery = request.getParameter("search");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Мои друзья</title>
    <style>
        body { font-family: Arial; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 0 auto; }
        .header { background: #1877f2; color: white; padding: 15px; border-radius: 10px; margin-bottom: 20px; }
        .header a { color: white; margin-left: 15px; text-decoration: none; }
        .card { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; }
        .search-box { width: 100%; padding: 10px; margin-bottom: 10px; border: 1px solid #ddd; border-radius: 8px; }
        .btn { background: #1877f2; color: white; border: none; padding: 8px 16px; border-radius: 6px; cursor: pointer; }
        .btn-gray { background: #65676b; }
        .btn-green { background: #2ecc71; }
        .btn-red { background: #e74c3c; }
        .friend-item { padding: 10px; border-bottom: 1px solid #eee; display: flex; justify-content: space-between; align-items: center; }
        .friend-item a { text-decoration: none; color: #1877f2; }
        .empty { text-align: center; color: #65676b; padding: 30px; }
        .request-item { background: #f9f9f9; margin: 5px 0; border-radius: 8px; }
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

    <!-- Входящие запросы -->
    <div class="card">
        <h3>📨 Входящие запросы</h3>
        <%
            if (pendingRequests == null || pendingRequests.isEmpty()) {
        %>
            <div class="empty">Нет новых запросов</div>
        <%
            } else {
                for (User requester : pendingRequests) {
        %>
            <div class="friend-item request-item">
                <span>
                    <a href="user?id=<%= requester.getId() %>">
                        <%= requester.getFirstName() %> <%= requester.getLastName() %>
                    </a> (@<%= requester.getLogin() %>)
                </span>
                <div>
                    <form method="post" action="friends" style="display:inline;">
                        <input type="hidden" name="action" value="accept">
                        <input type="hidden" name="friendId" value="<%= requester.getId() %>">
                        <button type="submit" class="btn btn-green">✅ Принять</button>
                    </form>
                    <form method="post" action="friends" style="display:inline;">
                        <input type="hidden" name="action" value="decline">
                        <input type="hidden" name="friendId" value="<%= requester.getId() %>">
                        <button type="submit" class="btn btn-red">❌ Отклонить</button>
                    </form>
                </div>
            </div>
        <%
                }
            }
        %>
    </div>

    <!-- Поиск пользователей -->
    <div class="card">
        <h3>🔍 Поиск пользователей</h3>
        <form method="get" action="friends">
            <input type="text" name="search" class="search-box" placeholder="Введите логин или имя..." value="<%= searchQuery != null ? searchQuery : "" %>"/>
            <button type="submit" class="btn">Найти</button>
        </form>

        <%
            if (searchResults != null && !searchResults.isEmpty()) {
        %>
            <h4>Результаты:</h4>
            <%
                for (User user : searchResults) {
            %>
                <div class="friend-item">
                    <span>
                        <a href="user?id=<%= user.getId() %>">
                            <%= user.getFirstName() %> <%= user.getLastName() %>
                        </a> (@<%= user.getLogin() %>)
                    </span>
                    <form method="post" action="friends">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="friendId" value="<%= user.getId() %>">
                        <button type="submit" class="btn">➕ Добавить в друзья</button>
                    </form>
                </div>
            <%
                }
            }
        %>
    </div>

    <!-- Мои друзья -->
    <div class="card">
        <h3>👥 Мои друзья</h3>
        <%
            if (friends == null || friends.isEmpty()) {
        %>
            <div class="empty">У вас пока нет друзей</div>
        <%
            } else {
                for (User friend : friends) {
        %>
            <div class="friend-item">
                <span>
                    <a href="user?id=<%= friend.getId() %>">
                        <%= friend.getFirstName() %> <%= friend.getLastName() %>
                    </a> (@<%= friend.getLogin() %>)
                </span>
                <form method="post" action="friends" style="margin:0">
                    <input type="hidden" name="action" value="remove">
                    <input type="hidden" name="friendId" value="<%= friend.getId() %>">
                    <button type="submit" class="btn btn-gray">Удалить</button>
                </form>
            </div>
        <%
                }
            }
        %>
    </div>
</div>
</body>
</html>