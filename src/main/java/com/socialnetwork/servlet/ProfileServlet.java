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

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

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

        String success = request.getParameter("success");
        if (success != null) {
            request.setAttribute("message", "✅ Профиль успешно обновлён!");
        }

        List<Post> myPosts = postDAO.getPostsByUser(user.getId());
        request.setAttribute("myPosts", myPosts);
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }
}