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
<title>Admin - Outlets</title>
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

<!-- ADD OUTLET -->
<div class="card">
    <h2>Add Outlet</h2>

    <form action="addOutlet" method="post" class="form-row">
        <input type="text" name="name" placeholder="Outlet Name" required>
        <button type="submit">Add Outlet</button>
    </form>
</div>

<!-- ALL OUTLETS -->
<div class="card">
    <h2>All Outlets</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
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
ResultSet rs = st.executeQuery("SELECT * FROM outlets");

while(rs.next()){
%>

     <tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("name")%></td>

    <!-- DELETE BUTTON -->
    <td>
        <a href="deleteOutlet?id=<%=rs.getInt("id")%>">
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