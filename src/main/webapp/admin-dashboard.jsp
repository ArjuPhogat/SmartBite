<%@ page import="java.sql.*" %>

<%
String admin = (String)session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("admin-login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="navbar">
    <div class="nav-links">
        <a href="admin-dashboard.jsp">Dashboard</a>
        <a href="admin-outlets.jsp">Outlets</a>
        <a href="admin-menu.jsp">Menu</a>
    </div>

    <div>
        <a href="logout">Logout</a>
    </div>
</div>

<div class="container">

    <h1>SmartBite Admin Dashboard</h1>
    <h2>All Orders</h2>

    <table class="admin-table">

        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Room</th>
            <th>Phone</th>
            <th>Item</th>
            <th>Outlet</th>
            <th>Status</th>
            <th>Verify</th>
        </tr>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root"
);

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM orders");

while(rs.next()){
%>

<tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("name")%></td>
    <td><%=rs.getString("room")%></td>
    <td><%=rs.getString("phone")%></td>
    <td><%=rs.getString("item")%></td>
    <td><%=rs.getString("outlet")%></td>
    <td class="status"><%=rs.getString("status")%></td>

    <td>
        <form action="verifyOtp" method="post" class="otp-box">

            <input type="hidden" name="id" value="<%=rs.getInt("id")%>">

            <input type="text" name="otp" placeholder="OTP" required>

            <button type="submit">Verify</button>

        </form>
    </td>
</tr>

<%
}
%>

    </table>

</div>

</body>
</html>