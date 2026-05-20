package com.socialnetwork.servlet;

import com.socialnetwork.dao.UserDAO;
import com.socialnetwork.model.User;
import com.socialnetwork.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String login = request.getParameter("login");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String bio = request.getParameter("bio");

        // Проверка на пустые поля
        if (login == null || login.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            response.sendRedirect("register.jsp?error=1");
            return;
        }

        // Проверка уникальности логина и email
        if (userDAO.isLoginExists(login)) {
            response.sendRedirect("register.jsp?error=1");
            return;
        }

        if (userDAO.isEmailExists(email)) {
            response.sendRedirect("register.jsp?error=1");
            return;
        }

        // Хешируем пароль
        String hashedPassword = PasswordUtil.hashPassword(password);

        // Создаем пользователя
        User user = new User();
        user.setLogin(login);
        user.setEmail(email);
        user.setPasswordHash(hashedPassword);
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setBio(bio);

        // Сохраняем в БД
        boolean success = userDAO.registerUser(user);

        if (success) {
            response.sendRedirect("login.jsp?registered=1");
        } else {
            response.sendRedirect("register.jsp?error=1");
        }
    }
}