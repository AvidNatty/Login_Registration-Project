package com.log.Regist;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection con = DatabaseConnection.initializeDatabase()) {
            String sql = "SELECT * FROM LoginRegist WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int id = rs.getInt("id");
                String dbEmail = rs.getString("email");
                String dbPassword = rs.getString("password");

                User user = new User(id, dbEmail, dbEmail, dbPassword);

                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                // Redirect to welcome page instead of profile
                response.sendRedirect("welcome.jsp");

            } else {
                response.setContentType("text/html");
                response.getWriter().println("<h2 style='color:red'>Invalid email or password!</h2>");
                response.getWriter().println("<a href='login.jsp'>Try again</a>");
            }

            rs.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database error: " + e.getMessage());
        }
    }
}
