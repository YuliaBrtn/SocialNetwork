<%@ page import="com.socialnetwork.model.User" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Редактирование профиля</title>
    <style>
        body { font-family: Arial; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 500px; margin: 0 auto; }
        .header { background: #1877f2; color: white; padding: 15px; border-radius: 10px; margin-bottom: 20px; }
        .header a { color: white; margin-left: 15px; text-decoration: none; }
        .card { background: white; padding: 25px; border-radius: 10px; box-shadow: 0 1px 3px rgba(0,0,0,0.1); }
        input, textarea { width: 95%; padding: 10px; margin: 10px 0; border: 1px solid #ddd; border-radius: 8px; }
        button { background: #1877f2; color: white; border: none; padding: 10px 20px; border-radius: 6px; cursor: pointer; }
        .error { color: red; margin-bottom: 10px; }
        .btn-cancel { background: #65676b; margin-left: 10px; text-decoration: none; padding: 10px 20px; border-radius: 6px; color: white; display: inline-block; }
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

    <div class="card">
        <h2>Редактирование профиля</h2>

        <% if (error != null) { %>
            <div class="error">❌ Ошибка при сохранении. Попробуйте ещё раз.</div>
        <% } %>

        <form method="post" action="editProfile">
            <label>Имя:</label>
            <input type="text" name="firstName" value="<%= currentUser.getFirstName() != null ? currentUser.getFirstName() : "" %>">

            <label>Фамилия:</label>
            <input type="text" name="lastName" value="<%= currentUser.getLastName() != null ? currentUser.getLastName() : "" %>">

            <label>О себе:</label>
            <textarea name="bio" rows="4"><%= currentUser.getBio() != null ? currentUser.getBio() : "" %></textarea>

            <button type="submit">💾 Сохранить изменения</button>
            <a href="profile" class="btn-cancel">Отмена</a>
        </form>
    </div>
</div>
</body>
</html>