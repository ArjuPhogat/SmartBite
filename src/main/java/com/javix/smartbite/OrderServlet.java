package com.javix.smartbite;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

response.setContentType("text/html");
PrintWriter out = response.getWriter();

String name = request.getParameter("name");
String room = request.getParameter("room");
String phone = request.getParameter("phone");
String item = request.getParameter("item");
String outlet = request.getParameter("outlet");
String payment = "COD"; // fixed

// Phone validation
if(phone == null || !phone.matches("\\d{10}")){
out.println("<h3 class='error-msg'>Phone number must be exactly 10 digits</h3>");
return;
}

int otp = (int)(Math.random()*9000)+1000;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root"
);

HttpSession session = request.getSession();
String username = (String) session.getAttribute("username");

PreparedStatement ps = con.prepareStatement(
"INSERT INTO orders(name,room,phone,item,outlet,status,otp,username,payment) VALUES(?,?,?,?,?,?,?,?,?)"
);

ps.setString(1,name);
ps.setString(2,room);
ps.setString(3,phone);
ps.setString(4,item);
ps.setString(5,outlet);
ps.setString(6,"Pending");
ps.setInt(7,otp);
ps.setString(8,username);
ps.setString(9,payment);

ps.executeUpdate();

// SUCCESS PAGE
out.println("<html>");
out.println("<head>");
out.println("<link rel='stylesheet' href='css/style.css'>");
out.println("</head>");

out.println("<body>");

out.println("<div class='navbar'>");
out.println("<a href='index.jsp'>Home</a>");
out.println("<a href='outlets.jsp'>Outlets</a>");
out.println("<a href='track.jsp'>Track</a>");
out.println("<a href='history.jsp'>History</a>");
out.println("<a href='logout'>Logout</a>");
out.println("</div>");

out.println("<div class='container'>");
out.println("<div class='success-box'>");

out.println("<h2>Order Placed Successfully</h2>");
out.println("<p>Item: "+item+"</p>");
out.println("<p>Outlet: "+outlet+"</p>");
out.println("<p>Payment: COD</p>");
out.println("<h3>Your OTP: "+otp+"</h3>");

// Track button
out.println("<a href='track.jsp'><button class='btn'>Track Order</button></a>");

out.println("</div>");
out.println("</div>");

out.println("</body>");
out.println("</html>");

}
catch(Exception e){
e.printStackTrace();
out.println("<h3 class='error-msg'>Error placing order</h3>");
}

}
}