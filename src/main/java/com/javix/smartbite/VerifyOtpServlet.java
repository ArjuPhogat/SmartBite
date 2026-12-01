package com.javix.smartbite;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/verifyOtp")

public class VerifyOtpServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

int id = Integer.parseInt(request.getParameter("id"));
int otp = Integer.parseInt(request.getParameter("otp"));

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root");

PreparedStatement ps = con.prepareStatement(
"UPDATE orders SET status='Delivered' WHERE id=? AND otp=?");

ps.setInt(1,id);
ps.setInt(2,otp);

int i = ps.executeUpdate();

if(i>0){

response.sendRedirect("admin-dashboard.jsp?msg=success");

}else{

response.sendRedirect("admin-dashboard.jsp?msg=error");

}

}

catch(Exception e){
e.printStackTrace();
}

}
}