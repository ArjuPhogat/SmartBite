package com.javix.smartbite;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/updateStatus")

public class UpdateStatusServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

int id = Integer.parseInt(request.getParameter("id"));
String status = request.getParameter("status");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root");

PreparedStatement ps = con.prepareStatement(
"UPDATE orders SET status=? WHERE id=?");

ps.setString(1,status);
ps.setInt(2,id);

ps.executeUpdate();

response.sendRedirect("admin-dashboard.jsp");

}

catch(Exception e){
e.printStackTrace();
}

}
}