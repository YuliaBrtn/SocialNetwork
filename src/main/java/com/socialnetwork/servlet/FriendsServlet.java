package com.socialnetwork.servlet;

import com.socialnetwork.dao.FriendshipDAO;
import com.socialnetwork.dao.UserDAO;
import com.socialnetwork.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/friends")
public class FriendsServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();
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

        // Поиск пользователей
        String searchQuery = request.getParameter("search");
        if (searchQuery != null && !searchQuery.trim().isEmpty()) {
            List<User> results = userDAO.searchUsers(searchQuery, currentUser.getId());
            // Убираем тех, кто уже в друзьях или есть запрос
            results.removeIf(u -> {
                String status = friendshipDAO.getFriendshipStatus(currentUser.getId(), u.getId());
                return "ACCEPTED".equals(status) || "PENDING".equals(status);
            });
            request.setAttribute("searchResults", results);
        }

        // Список друзей
        List<User> friends = friendshipDAO.getFriends(currentUser.getId());
        request.setAttribute("friends", friends);

        // Входящие запросы
        List<User> pendingRequests = friendshipDAO.getPendingRequests(currentUser.getId());
        request.setAttribute("pendingRequests", pendingRequests);

        request.getRequestDispatcher("/friends.jsp").forward(request, response);
    }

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
        int friendId = Integer.parseInt(request.getParameter("friendId"));

        switch (action) {
            case "add":
                friendshipDAO.sendFriendRequest(currentUser.getId(), friendId);
                break;
            case "accept":
                friendshipDAO.acceptRequest(currentUser.getId(), friendId);
                break;
            case "decline":
                friendshipDAO.declineRequest(currentUser.getId(), friendId);
                break;
            case "remove":
                friendshipDAO.removeFriend(currentUser.getId(), friendId);
                break;
        }

        response.sendRedirect("friends");
    }
}