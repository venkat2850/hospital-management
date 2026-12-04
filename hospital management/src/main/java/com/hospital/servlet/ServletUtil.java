package com.hospital.servlet;

import java.io.IOException;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/** Small helpers shared by the servlets. */
public final class ServletUtil {

    private ServletUtil() { }

    /** Parses a request parameter as int, returning 0 when it is missing or invalid. */
    public static int parseInt(String value) {
        try {
            return Integer.parseInt(value.trim());
        } catch (Exception e) {
            return 0;
        }
    }

    /** Parses a request parameter as double, returning 0 when it is missing or invalid. */
    public static double parseDouble(String value) {
        try {
            return Double.parseDouble(value.trim());
        } catch (Exception e) {
            return 0;
        }
    }

    /** Stores a one-time message in the session (shown on the next page). */
    public static void flash(HttpServletRequest request, boolean success, String text) {
        HttpSession session = request.getSession(true);
        if (success) {
            session.setAttribute("message", text);
        } else {
            session.setAttribute("error", text);
        }
    }

    /** Redirects to a path inside the application context. */
    public static void redirect(HttpServletRequest request, HttpServletResponse response, String path)
            throws IOException {
        response.sendRedirect(request.getContextPath() + path);
    }
}
