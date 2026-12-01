package com.javix.smartbite;

import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,HttpServletResponse response)
throws ServletException, IOException {

String username = request.getParameter("username");
String password = request.getParameter("password");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root"
);

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM users WHERE username=? AND password=?"
);

ps.setString(1,username);
ps.setString(2,password);

ResultSet rs = ps.executeQuery();

if(rs.next()){

HttpSession session = request.getSession();
session.setAttribute("username", username);
session.setAttribute("role", "user");
response.sendRedirect("outlets.jsp");

}
else{

response.sendRedirect("login.jsp?msg=invalid");

}

}
catch(Exception e){

e.printStackTrace();

}

}
}