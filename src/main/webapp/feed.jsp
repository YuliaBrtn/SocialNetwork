<%@ page import="com.socialnetwork.model.Post" %>
<%@ page import="com.socialnetwork.model.Comment" %>
<%@ page import="com.socialnetwork.model.User" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Post> feedPosts = (List<Post>) request.getAttribute("feedPosts");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Моя лента</title>
    <style>
        body { font-family: Arial; background: #f0f2f5; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 0 auto; }
        .header { background: #1877f2; color: white; padding: 15px; border-radius: 10px; margin-bottom: 20px; }
        .header a { color: white; margin-left: 15px; text-decoration: none; }
        .create-post { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; }
        textarea { width: 95%; padding: 10px; border: 1px solid #ddd; border-radius: 8px; }
        button { background: #1877f2; color: white; border: none; padding: 8px 16px; border-radius: 6px; cursor: pointer; margin-top: 10px; }
        .post { background: white; padding: 15px; border-radius: 10px; margin-bottom: 15px; position: relative; }
        .post-author { font-weight: bold; }
        .post-author a { text-decoration: none; color: #1877f2; }
        .delete-post-btn { float: right; color: red; text-decoration: none; cursor: pointer; font-size: 14px; }
        .post-date { font-size: 12px; color: #65676b; margin-bottom: 10px; }
        .post-content { margin-bottom: 10px; }
        .comments-section { margin-top: 15px; padding-top: 10px; border-top: 1px solid #eee; }
        .comment { padding: 8px 0; border-bottom: 1px solid #f0f0f0; }
        .comment-author { font-weight: bold; font-size: 13px; color: #1877f2; }
        .comment-date { font-size: 10px; color: #65676b; margin-left: 10px; }
        .comment-content { margin-top: 5px; font-size: 13px; }
        .comment-form { margin-top: 10px; display: flex; gap: 10px; }
        .comment-input { flex: 1; padding: 8px; border: 1px solid #ddd; border-radius: 8px; }
        .comment-btn { background: #1877f2; color: white; border: none; padding: 8px 15px; border-radius: 6px; cursor: pointer; font-size: 12px; }
        .delete-comment { color: red; font-size: 11px; text-decoration: none; margin-left: 10px; }
        .empty { text-align: center; color: #65676b; padding: 40px; background: white; border-radius: 10px; }
    </style>
    <script>
        function confirmDeletePost(postId) {
            if (confirm("🗑️ Удалить этот пост?\nЭто действие нельзя отменить.")) {
                var form = document.createElement("form");
                form.method = "post";
                form.action = "feed";
                var actionInput = document.createElement("input");
                actionInput.type = "hidden";
                actionInput.name = "action";
                actionInput.value = "deletePost";
                var postIdInput = document.createElement("input");
                postIdInput.type = "hidden";
                postIdInput.name = "postId";
                postIdInput.value = postId;
                form.appendChild(actionInput);
                form.appendChild(postIdInput);
                document.body.appendChild(form);
                form.submit();
            }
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

    <div class="create-post">
        <form method="post" action="feed">
            <textarea name="content" rows="3" placeholder="Что у вас нового?" required></textarea>
            <button type="submit">Опубликовать</button>
        </form>
    </div>

    <h3>Лента новостей</h3>

    <%
        if (feedPosts == null || feedPosts.isEmpty()) {
    %>
        <div class="empty">
            📭 Пока нет постов.<br/>
            Добавьте друзей, чтобы видеть их публикации!
        </div>
    <%
        } else {
            for (Post post : feedPosts) {
    %>
        <div class="post">
            <div class="post-author">
                <a href="user?id=<%= post.getUserId() %>">
                    <%= post.getAuthorName() %>
                </a>
                <% if (post.getUserId() == currentUser.getId()) { %>
                    <span class="delete-post-btn" onclick="confirmDeletePost(<%= post.getId() %>)">🗑️ Удалить</span>
                <% } %>
            </div>
            <div class="post-date"><%= post.getCreatedAt() %></div>
            <div class="post-content"><%= post.getContent() %></div>

            <div class="comments-section">
                <div style="font-size: 12px; color: #65676b; margin-bottom: 8px;">💬 Комментарии (<%= post.getCommentCount() %>)</div>

                <%
                    List<Comment> comments = post.getComments();
                    if (comments != null && !comments.isEmpty()) {
                        for (Comment comment : comments) {
                %>
                    <div class="comment">
                        <span class="comment-author"><%= comment.getAuthorName() %></span>
                        <span class="comment-date"><%= comment.getCreatedAt() %></span>
                        <% if (comment.getUserId() == currentUser.getId()) { %>
                            <a href="comment?action=delete&commentId=<%= comment.getId() %>" class="delete-comment" onclick="return confirm('Удалить комментарий?')">🗑️</a>
                        <% } %>
                        <div class="comment-content"><%= comment.getContent() %></div>
                    </div>
                <%
                        }
                    } else {
                %>
                    <div style="font-size: 12px; color: #999;">Нет комментариев. Будьте первым!</div>
                <%
                    }
                %>

                <form method="post" action="comment" class="comment-form">
                    <input type="hidden" name="action" value="add">
                    <input type="hidden" name="postId" value="<%= post.getId() %>">
                    <input type="text" name="content" class="comment-input" placeholder="Написать комментарий..." required>
                    <button type="submit" class="comment-btn">📝</button>
                </form>
            </div>
        </div>
    <%
            }
        }
    %>
</div>
</body>
</html>