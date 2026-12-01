package com.javix.smartbite;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/register")

public class RegisterServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,HttpServletResponse response)
throws ServletException,IOException{

String username = request.getParameter("username");
String password = request.getParameter("password");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root");

PreparedStatement check = con.prepareStatement(
"SELECT * FROM users WHERE username=?");

check.setString(1,username);

ResultSet rs = check.executeQuery();

if(rs.next()){

response.sendRedirect("register.jsp?msg=exists");

}else{

PreparedStatement ps = con.prepareStatement(
"INSERT INTO users(username,password) VALUES(?,?)");

ps.setString(1,username);
ps.setString(2,password);

ps.executeUpdate();

response.sendRedirect("login.jsp?msg=registered");

}

}catch(Exception e){

e.printStackTrace();

}

}
}