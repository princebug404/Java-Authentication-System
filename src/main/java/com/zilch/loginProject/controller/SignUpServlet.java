package com.zilch.loginProject.controller;

import com.zilch.loginProject.dao.RegistrationStatus;
import com.zilch.loginProject.dao.UserDao;
import com.zilch.loginProject.model.User;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;


@WebServlet("/SignUpServlet")
public class SignUpServlet extends HttpServlet {

    private String validateInput(String fullName, String username, String email, String password, String confirmPassword) {

        if (fullName.isEmpty()) {
            return "Name cannot be empty";
        } else if (username.isEmpty()) {
            return "username cannot be empty";
        } else if (email.isEmpty()) {
            return "email cannot be empty";
        } else if (password.isEmpty()) {
            return "password cannot be empty";
        } else if (!(password.equals(confirmPassword))) {
            return "password do not match";
        }

        return null;
    }

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
            ) throws ServletException, IOException {

        RequestDispatcher requestDispatcher = request.getRequestDispatcher("/views/signup.jsp");

        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        String error = validateInput(fullName, username, email, password, confirmPassword);

        if (error != null) {
            RequestDispatcher dispatcher = request.getRequestDispatcher("views/signup.jsp");
            request.setAttribute("error", error);
            dispatcher.forward(request, response);
            return;
        }

        User user = new User();
        UserDao userDao = new UserDao();

        user.setFullName(fullName);
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(password);


        RegistrationStatus status = userDao.registerUser(user);

        switch (status) {
            case SUCCESS:
                System.out.println("login redirect");
                response.sendRedirect("views/login.jsp");
                break;
            case USERNAME_EXISTS:
                request.setAttribute("error", "Username already exists");
                requestDispatcher.forward(request, response);
                break;
            case EMAIL_EXISTS:
                request.setAttribute("error", "Email already exists");
                requestDispatcher.forward(request, response);
                break;
            case DATABASE_ERROR:
                request.setAttribute("error", "Something went wrong please try again");
                requestDispatcher.forward(request, response);
                break;
        }
    }
}
