package com.javix.smartbite;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddMenuServlet")

public class AddMenuServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,HttpServletResponse response)
throws ServletException,IOException{

String item = request.getParameter("item_name");
String price = request.getParameter("price");
String outlet = request.getParameter("outlet");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root");

PreparedStatement ps = con.prepareStatement(
"INSERT INTO menu(item_name,price,outlet) VALUES(?,?,?)");

ps.setString(1,item);
ps.setString(2,price);
ps.setString(3,outlet);

ps.executeUpdate();

response.sendRedirect("admin-menu.jsp");

}

catch(Exception e){
e.printStackTrace();
}

}
}