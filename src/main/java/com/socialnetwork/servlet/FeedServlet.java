package com.socialnetwork.servlet;

import com.socialnetwork.dao.PostDAO;
import com.socialnetwork.model.Post;
import com.socialnetwork.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/feed")
public class FeedServlet extends HttpServlet {

    private PostDAO postDAO = new PostDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Post> feedPosts = postDAO.getFeedForUserWithComments(user.getId());
        request.setAttribute("feedPosts", feedPosts);
        request.getRequestDispatcher("/feed.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        // Удаление поста
        if ("deletePost".equals(action)) {
            int postId = Integer.parseInt(request.getParameter("postId"));
            postDAO.deletePost(postId, user.getId());
            response.sendRedirect("feed");
            return;
        }

        // Создание нового поста
        String content = request.getParameter("content");
        if (content != null && !content.trim().isEmpty()) {
            Post post = new Post(user.getId(), content);
            postDAO.createPost(post);
        }

        response.sendRedirect("feed");
    }
}