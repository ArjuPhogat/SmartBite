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
<title>Admin - Menu</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<!-- NAVBAR -->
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

<!-- ADD ITEM -->
<div class="card">
    <h2>Add New Food Item</h2>

    <form action="addMenu" method="post" class="form-row">
        <input type="text" name="item_name" placeholder="Food Name" required>
        <input type="text" name="price" placeholder="Price" required>
        <input type="text" name="outlet" placeholder="Outlet Name" required>
        <button type="submit">Add Item</button>
    </form>
</div>

<!-- CURRENT MENU -->
<div class="card">
    <h2>Current Menu</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Item</th>
            <th>Price</th>
            <th>Outlet</th>
            <th>Delete</th>
        </tr>

<%
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/smartbite",
"root",
"Root"
);

Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM menu");

while(rs.next()){
%>

         <tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("item_name")%></td>
    <td>₹<%=rs.getString("price")%></td>
    <td><%=rs.getString("outlet")%></td>

    <!-- DELETE BUTTON -->
    <td>
        <a href="deleteMenu?id=<%=rs.getInt("id")%>">
            <button>Delete</button>
        </a>
    </td>
</tr>
<%
}
%>

    </table>
</div>

</div>

</body>
</html>