package com.javix.smartbite;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

response.setContentType("text/html");
PrintWriter out = response.getWriter();

out.println("<h2>SmartBite Orders</h2>");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root");

Statement st = con.createStatement();

ResultSet rs = st.executeQuery("SELECT * FROM orders");

out.println("<table border='1'>");

out.println("<tr>");
out.println("<th>Name</th>");
out.println("<th>Room</th>");
out.println("<th>Phone</th>");
out.println("<th>Item</th>");
out.println("<th>Outlet</th>");
out.println("</tr>");

while(rs.next()){

out.println("<tr>");

out.println("<td>"+rs.getString("name")+"</td>");
out.println("<td>"+rs.getString("room")+"</td>");
out.println("<td>"+rs.getString("phone")+"</td>");
out.println("<td>"+rs.getString("item")+"</td>");
out.println("<td>"+rs.getString("outlet")+"</td>");

out.println("</tr>");
}

out.println("</table>");

}
catch(Exception e){
e.printStackTrace();
}

}
}