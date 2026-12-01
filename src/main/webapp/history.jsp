<%@ page import="java.sql.*" %>

<%
String username = (String)session.getAttribute("username");

if(username == null){
response.sendRedirect("login.jsp");
}
%>

<!DOCTYPE html>
<html>

<head>
<title>Order History</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="navbar">
<a href="index.jsp">Home</a>
<a href="outlets.jsp">Outlets</a>
<a href="track.jsp">Track</a>
<a href="history.jsp">History</a>
<a href="logout">Logout</a>
</div>

<div class="container">

<h2>Your Orders</h2>

<table class="menu-table">

<tr>
<th>Item</th>
<th>Outlet</th>
<th>Status</th>
<th>Payment</th>
<th>OTP</th>
</tr>

<%

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root"
);

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM orders WHERE username=? ORDER BY id DESC"
);

ps.setString(1,username);

ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>
<td><%=rs.getString("item")%></td>
<td><%=rs.getString("outlet")%></td>
<td><%=rs.getString("status")%></td>
<td><%=rs.getString("payment")%></td>
<td><%=rs.getInt("otp")%></td>
</tr>

<%
}
%>

</table>

</div>

</body>
</html>