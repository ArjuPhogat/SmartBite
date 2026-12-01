package com.javix.smartbite;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/deleteOutlet")

public class DeleteOutletServlet extends HttpServlet {

protected void doGet(HttpServletRequest request,HttpServletResponse response)
throws ServletException,IOException{

String id = request.getParameter("id");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root");

PreparedStatement ps = con.prepareStatement(
"DELETE FROM outlets WHERE id=?");

ps.setString(1,id);

ps.executeUpdate();

response.sendRedirect("admin-outlets.jsp");

}

catch(Exception e){
e.printStackTrace();
}

}
}