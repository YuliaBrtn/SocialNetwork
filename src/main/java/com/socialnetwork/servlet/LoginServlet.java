package com.socialnetwork.servlet;

import com.socialnetwork.dao.UserDAO;
import com.socialnetwork.model.User;
import com.socialnetwork.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println(">>> LoginServlet вызван! <<<");

        String login = request.getParameter("login");
        String password = request.getParameter("password");

        System.out.println("Логин: " + login);
        System.out.println("Пароль: " + password);

        if (login == null || password == null) {
            System.out.println("Логин или пароль null");
            response.sendRedirect("login.jsp?error=1");
            return;
        }

        User user = userDAO.findByLogin(login);

        if (user == null) {
            System.out.println("Пользователь не найден: " + login);
            response.sendRedirect("login.jsp?error=1");
            return;
        }

        System.out.println("Пользователь найден: " + user.getLogin());
        System.out.println("Хеш из БД: " + user.getPasswordHash());

        boolean passwordMatches = PasswordUtil.checkPassword(password, user.getPasswordHash());
        System.out.println("Пароль совпадает: " + passwordMatches);

        if (passwordMatches) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            System.out.println("Сессия создана, перенаправление на feed");
            response.sendRedirect("feed");
        } else {
            System.out.println("Пароль не совпадает");
            response.sendRedirect("login.jsp?error=1");
        }
    }
}