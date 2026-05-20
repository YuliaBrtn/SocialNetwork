package com.socialnetwork.servlet;

import com.socialnetwork.dao.CommentDAO;
import com.socialnetwork.model.Comment;
import com.socialnetwork.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/comment")
public class CommentServlet extends HttpServlet {

    private CommentDAO commentDAO = new CommentDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            int postId = Integer.parseInt(request.getParameter("postId"));
            String content = request.getParameter("content");

            if (content != null && !content.trim().isEmpty()) {
                Comment comment = new Comment(postId, currentUser.getId(), content);
                commentDAO.addComment(comment);
            }

        } else if ("delete".equals(action)) {
            int commentId = Integer.parseInt(request.getParameter("commentId"));
            commentDAO.deleteComment(commentId, currentUser.getId());
        }

        // Возвращаемся на страницу ленты
        String referer = request.getHeader("referer");
        if (referer != null && !referer.isEmpty()) {
            response.sendRedirect(referer);
        } else {
            response.sendRedirect("feed");
        }
    }
}