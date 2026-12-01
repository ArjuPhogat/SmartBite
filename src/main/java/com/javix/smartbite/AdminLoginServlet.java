package com.javix.smartbite;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/smartbite",
                    "root",
                    "Root"
            );

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM admins WHERE username=? AND password=?"
            );

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // ✅ SET SESSION (IMPORTANT)
                HttpSession session = request.getSession();
                session.setAttribute("admin", username);

                // ✅ REDIRECT
                response.sendRedirect("admin-dashboard.jsp");

            } else {
                response.sendRedirect("admin-login.jsp?msg=invalid");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}