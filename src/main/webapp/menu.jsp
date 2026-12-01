 <%@ page import="java.sql.*" %>
<%
String outlet = request.getParameter("outlet");
%>

<!DOCTYPE html>
<html>
<head>

<title>SmartBite Menu</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="navbar">
<a href="index.jsp">Home</a>
<a href="outlets.jsp">Outlets</a>
<a href="track.jsp">Track Order</a>
<a href="history.jsp">History</a>
<a href="logout">Logout</a>
</div>

<div class="container">

<h2>Menu - <%=outlet%></h2>

<table class="menu-table">

<tr>
<th>Food Item</th>
<th>Price</th>
<th>Order</th>
</tr>

<%
try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root"
);

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM menu WHERE outlet=?"
);

ps.setString(1,outlet);

ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<tr>

<td><%=rs.getString("item_name")%></td>

<td>₹<%=rs.getInt("price")%></td>

<td>

<form action="order.jsp" method="post">

<input type="hidden" name="item"
value="<%=rs.getString("item_name")%>">

<input type="hidden" name="outlet"
value="<%=outlet%>">

<button class="btn">Order</button>

</form>

</td>

</tr>

<%
}

}
catch(Exception e){
%>

<tr>
<td colspan="3">Error loading menu</td>
</tr>

<%
}
%>

</table>

</div>

</body>
</html>