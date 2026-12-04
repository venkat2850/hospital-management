package com.hospital.filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Blocks direct access to the /admin/* and /user/* pages when the
 * matching user is not logged in.
 */
@WebFilter(urlPatterns = { "/admin/*", "/user/*" })
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String path = req.getRequestURI().substring(req.getContextPath().length());
        boolean adminArea = path.startsWith("/admin/");

        HttpSession session = req.getSession(false);
        Object loggedUser = session == null ? null
                : (adminArea ? session.getAttribute("admin") : session.getAttribute("patient"));

        if (loggedUser != null) {
            chain.doFilter(request, response);
            return;
        }

        req.setAttribute("error", "Please login to continue.");
        req.getRequestDispatcher("/login.jsp").forward(req, res);
    }
}
