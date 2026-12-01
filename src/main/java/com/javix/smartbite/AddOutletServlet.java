package com.javix.smartbite;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddOutletServlet")

public class AddOutletServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,HttpServletResponse response)
throws ServletException,IOException{

String name = request.getParameter("name");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root");

PreparedStatement ps = con.prepareStatement(
"INSERT INTO outlets(name) VALUES(?)");

ps.setString(1,name);

ps.executeUpdate();

con.close();

response.sendRedirect("admin-outlets.jsp");

}catch(Exception e){

e.printStackTrace();

}

}

}