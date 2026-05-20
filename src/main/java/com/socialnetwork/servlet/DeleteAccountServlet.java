package com.socialnetwork.servlet;

import com.socialnetwork.dao.UserDAO;
import com.socialnetwork.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/deleteAccount")
public class DeleteAccountServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String confirm = request.getParameter("confirm");

        if ("yes".equals(confirm)) {
            // Удаляем пользователя
            userDAO.deleteUser(currentUser.getId());
            // Завершаем сессию
            session.invalidate();
            // Перенаправляем на главную
            response.sendRedirect("index.jsp?deleted=1");
        } else {
            response.sendRedirect("profile");
        }
    }
}