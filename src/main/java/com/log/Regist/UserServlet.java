package com.log.Regist;

import javax.servlet.http.*;
import javax.servlet.*;
import java.io.IOException;

public class UserServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        HttpSession session = request.getSession(false); // don't create new session if null

        switch (action == null ? "" : action) {
            case "logout":
                if (session != null) session.invalidate();
                response.sendRedirect("login.jsp");
                break;

            case "profile":
                if (session != null && session.getAttribute("user") != null) {
                    // Forward to profile.jsp instead of redirecting
                    RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
                    dispatcher.forward(request, response);
                } else {
                    response.sendRedirect("login.jsp");
                }
                break;

            default:
                // default fallback: if user is logged in, go to profile
                if (session != null && session.getAttribute("user") != null) {
                    RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
                    dispatcher.forward(request, response);
                } else {
                    response.sendRedirect("login.jsp");
                }
                break;
        }
    }

    // Optional: handle POST if needed
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
