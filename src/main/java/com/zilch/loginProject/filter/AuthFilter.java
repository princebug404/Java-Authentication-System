package com.zilch.loginProject.filter;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

//@WebFilter("/views/profile.jsp")
public class AuthFilter extends HttpFilter implements Filter {

    @Override
    public void doFilter(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain chain
    ) throws ServletException, IOException {

        System.out.println("Auth filter running!");

        HttpSession session = request.getSession(false);

        if (session != null && (session.getAttribute("loggedInUser")  != null)) {
            chain.doFilter(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/index");
        }
    }

}
