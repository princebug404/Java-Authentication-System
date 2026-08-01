package com.zilch.loginProject.filter;


import com.zilch.loginProject.dao.UserDao;
import com.zilch.loginProject.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;


//@WebFilter("/*")
public class RememberMeFilter implements Filter {

    @Override
    public void doFilter(
            ServletRequest request,
            ServletResponse response,
            FilterChain chain
    ) throws ServletException, IOException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);

        if (session != null) {
            chain.doFilter(req, res);
            return;
        }

        Cookie[] cookies = req.getCookies();
        String rememberToken = null;

        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("rememberToken".equals(cookie.getName())) {
                    rememberToken = cookie.getValue();
                    break;
                }
            }
        }

        if (rememberToken == null) {
            chain.doFilter(req, res);
            return;

        }

        UserDao userDao = new UserDao();
        User user = userDao.findUserByRememberToken(rememberToken);

        if (user == null) {
            Cookie deleteCookie = new Cookie("rememberToken", "");
            deleteCookie.setMaxAge(0);
            deleteCookie.setPath("/");

            res.addCookie(deleteCookie);
            chain.doFilter(req, res);
            return;
        }

        session = req.getSession();
        session.setAttribute("loggedInUser", user);

        chain.doFilter(req, res);

    }

}
