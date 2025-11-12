package com.log.Regist;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class UpdateProfile extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String newUsername = request.getParameter("username");
        String newEmail = request.getParameter("email");

        try (Connection con = DatabaseConnection.initializeDatabase()) {
            PreparedStatement ps = con.prepareStatement(
                    "UPDATE LoginRegist SET username=?, email=? WHERE id=?"
            );
            ps.setString(1, newUsername);
            ps.setString(2, newEmail);
            ps.setInt(3, user.getId());

            int updated = ps.executeUpdate();
            if (updated > 0) {
                user.setUsername(newUsername);
                user.setEmail(newEmail);
                session.setAttribute("user", user);
                response.sendRedirect("profile.jsp");
            } else {
                response.getWriter().println("Update failed!");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
