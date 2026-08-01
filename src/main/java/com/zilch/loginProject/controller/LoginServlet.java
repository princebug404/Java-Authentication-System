package com.zilch.loginProject.controller;

import com.zilch.loginProject.dao.UserDao;
import com.zilch.loginProject.model.User;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.security.SecureRandom;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Base64;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private UserDao userDao;

    @Override
    public void init() {
        userDao = new UserDao();
    }

    @Override
    public void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/views/login.jsp");

        String identifier = request.getParameter("identifier");
        String password = request.getParameter("password");
        String remember = request.getParameter("remember");

        User user = new User();

        if (identifier.contains("@")) {
            user.setEmail(identifier);
            user.setUsername(null);
        } else {
            user.setUsername(identifier);
            user.setEmail(null);
        }
        user.setPassword(password);

        try {
            User loggedInUser = userDao.loginUser(user);

            if (loggedInUser != null) {
                HttpSession session = request.getSession();
                session.setAttribute("loggedInUser", loggedInUser);

                if (remember != null) {

                    String date = getDate();
                    String randomToken = randomTokenGenerator();
                    while (true) {
                        date = getDate();
                        randomToken = randomTokenGenerator();

                        user.setRememberDate(date);
                        user.setRandomToken(randomToken);

                        Boolean inserted = userDao.rememberUser(user);

                        if (inserted) {
                            break;
                        }
                    }

                    Cookie cookie = new Cookie("rememberToken", randomToken);
                    cookie.setMaxAge(60*60*24*30);
                    cookie.setHttpOnly(true);
                    cookie.setPath("/");
                    response.addCookie(cookie);


                }

                response.sendRedirect("views/profile.jsp");
            } else {
                request.setAttribute("errorMessage", "Wrong username/email or password");
                dispatcher.forward(request, response);
            }

        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    private String randomTokenGenerator() {
        SecureRandom random = new SecureRandom();
        byte[] bytes = new byte[32];
        random.nextBytes(bytes);

        return Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
    }

    private String getDate() {
        LocalDateTime dateTime = LocalDateTime.now();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");

        return dateTime.format(formatter);
    }
}
