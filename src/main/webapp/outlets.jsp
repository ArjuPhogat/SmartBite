<%@ page import="java.sql.*" %>

<%
String role = (String)session.getAttribute("role");

if(role==null || !role.equals("user")){
response.sendRedirect("login.jsp");
}
%>

<!DOCTYPE html>
<html>

<head>
<title>Outlets</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="navbar">

<div class="nav-links">

<a href="user-dashboard.jsp">Home</a>
<a href="outlets.jsp">Outlets</a>
<a href="history.jsp">My Orders</a>
<a href="track.jsp">Track Order</a>

</div>

<div>
<a href="logout">Logout</a>
</div>

</div>


<div class="container">

<h1>Food Outlets</h1>

<%

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root");

Statement st = con.createStatement();

ResultSet rs = st.executeQuery("SELECT * FROM outlets");

while(rs.next()){

%>

<div class="outlet">

<h3><%=rs.getString("name")%></h3>

<a href="menu.jsp?outlet=<%=rs.getString("name")%>">

<button class="btn">View Menu</button>

</a>

</div>

<%

}

%>

</div>

</body>
</html>