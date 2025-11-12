package com.log.Regist;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public RegisterServlet() {
        super();
    }

    // ✅ Handle GET requests safely
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();
        out.println("<h3>RegisterServlet is running!</h3>");
        out.println("<p>Please access this servlet via your registration form using POST.</p>");
    }

    // ✅ Handle POST (form submissions)
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String na = req.getParameter("name");
        String em = req.getParameter("email");
        String pa = req.getParameter("password");
        String ro = req.getParameter("role");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://127.0.0.1:3306/loginregistdb?useSSL=false&allowPublicKeyRetrieval=true",
                    "root",
                    "691928588"
            );

            String sql = "INSERT INTO LoginRegist (name,email,password,role) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, na);
            ps.setString(2, em);
            ps.setString(3, pa);
            ps.setString(4, ro);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                resp.sendRedirect("login.jsp");
            } else {
                resp.sendRedirect("register.jsp");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Database Error: " + e.getMessage());
        }
    }
}
