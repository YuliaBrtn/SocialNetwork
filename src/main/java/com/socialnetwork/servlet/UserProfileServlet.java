package com.socialnetwork.servlet;

import com.socialnetwork.dao.FriendshipDAO;
import com.socialnetwork.dao.PostDAO;
import com.socialnetwork.dao.UserDAO;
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

@WebServlet("/user")
public class UserProfileServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();
    private PostDAO postDAO = new PostDAO();
    private FriendshipDAO friendshipDAO = new FriendshipDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = Integer.parseInt(request.getParameter("id"));
        User profileUser = userDAO.findById(userId);

        if (profileUser == null) {
            response.sendRedirect("feed");
            return;
        }

        // Получаем посты пользователя
        List<Post> userPosts = postDAO.getPostsByUser(userId);

        // Получаем список друзей пользователя
        List<User> userFriends = friendshipDAO.getFriendsByUserId(userId);

        // Проверяем статус дружбы между текущим пользователем и просматриваемым
        String friendshipStatus = friendshipDAO.getFriendshipStatus(currentUser.getId(), userId);

        request.setAttribute("profileUser", profileUser);
        request.setAttribute("userPosts", userPosts);
        request.setAttribute("userFriends", userFriends);
        request.setAttribute("friendshipStatus", friendshipStatus);
        request.setAttribute("isCurrentUser", currentUser.getId() == userId);

        request.getRequestDispatcher("/userProfile.jsp").forward(request, response);
    }
}