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
    List<Post> myPosts = (List<Post>) request.getAttribute("myPosts");
    String message = (String) request.getAttribute("message");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Мой профиль</title>
    <style>
        body { font-family: Arial; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 0 auto; }
        .header { background: #1877f2; color: white; padding: 15px; border-radius: 10px; margin-bottom: 20px; }
        .header a { color: white; margin-left: 15px; text-decoration: none; }
        .profile-card { background: white; padding: 25px; border-radius: 10px; margin-bottom: 20px; }
        .profile-field { margin: 15px 0; padding: 10px; border-bottom: 1px solid #eee; }
        .field-label { font-weight: bold; color: #1877f2; }
        .post { background: white; padding: 15px; border-radius: 10px; margin-bottom: 15px; position: relative; }
        .post-date { font-size: 12px; color: #65676b; margin-bottom: 10px; }
        .edit-btn { background: #1877f2; color: white; padding: 8px 16px; text-decoration: none; border-radius: 6px; display: inline-block; }
        .delete-account-btn { background: #e74c3c; color: white; padding: 8px 16px; text-decoration: none; border-radius: 6px; display: inline-block; margin-left: 10px; border: none; cursor: pointer; }
        .success-message { background: #2ecc71; color: white; padding: 10px; border-radius: 8px; margin-bottom: 20px; text-align: center; }
        .modal { display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; }
        .modal-content { background: white; margin: 20% auto; padding: 25px; width: 300px; border-radius: 10px; text-align: center; }
        .modal-buttons { margin-top: 20px; }
        .modal-buttons button { padding: 8px 20px; margin: 0 10px; border: none; border-radius: 6px; cursor: pointer; }
        .modal-yes { background: #e74c3c; color: white; }
        .modal-no { background: #65676b; color: white; }
    </style>
    <script>
        function showDeleteModal() {
            document.getElementById("deleteModal").style.display = "block";
        }
        function closeModal() {
            document.getElementById("deleteModal").style.display = "none";
        }
        function confirmDelete() {
            document.getElementById("deleteForm").submit();
        }
    </script>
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

    <% if (message != null) { %>
        <div class="success-message">
            <%= message %>
        </div>
    <% } %>

    <div class="profile-card">
        <h2>Мой профиль</h2>
        <div class="profile-field">
            <div class="field-label">Имя и фамилия</div>
            <div class="field-value"><%= currentUser.getFirstName() %> <%= currentUser.getLastName() %></div>
        </div>
        <div class="profile-field">
            <div class="field-label">Логин</div>
            <div class="field-value"><%= currentUser.getLogin() %></div>
        </div>
        <div class="profile-field">
            <div class="field-label">Email</div>
            <div class="field-value"><%= currentUser.getEmail() %></div>
        </div>
        <div class="profile-field">
            <div class="field-label">О себе</div>
            <div class="field-value"><%= currentUser.getBio() != null ? currentUser.getBio() : "Не указано" %></div>
        </div>

        <div style="margin-top: 20px;">
            <a href="editProfile" class="edit-btn">✏️ Редактировать профиль</a>
            <button onclick="showDeleteModal()" class="delete-account-btn">🗑️ Удалить аккаунт</button>
        </div>
    </div>

    <h3>Мои посты</h3>
    <%
        if (myPosts == null || myPosts.isEmpty()) {
    %>
        <p>У вас пока нет постов. Напишите что-нибудь в ленте!</p>
    <%
        } else {
            for (Post post : myPosts) {
    %>
        <div class="post">
            <div class="post-date"><%= post.getCreatedAt() %></div>
            <div><%= post.getContent() %></div>
        </div>
    <%
            }
        }
    %>
</div>

<!-- Модальное окно подтверждения удаления аккаунта -->
<div id="deleteModal" class="modal" style="display: none;">
    <div class="modal-content">
        <h3>⚠️ Удаление аккаунта</h3>
        <p>Вы уверены, что хотите удалить свой аккаунт?</p>
        <p style="color: red; font-size: 12px;">Это действие необратимо! Все ваши посты и комментарии будут удалены.</p>
        <div class="modal-buttons">
            <form id="deleteForm" method="post" action="deleteAccount" style="display: inline;">
                <input type="hidden" name="confirm" value="yes">
            </form>
            <button onclick="confirmDelete()" class="modal-yes">Да, удалить</button>
            <button onclick="closeModal()" class="modal-no">Нет, отмена</button>
        </div>
    </div>
</div>

<script>
    function showDeleteModal() {
        document.getElementById("deleteModal").style.display = "block";
    }
    function closeModal() {
        document.getElementById("deleteModal").style.display = "none";
    }
    function confirmDelete() {
        document.getElementById("deleteForm").submit();
    }
</script>
</body>
</html>