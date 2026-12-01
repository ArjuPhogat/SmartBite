<%@ page session="true" %>

<%
String username = (String) session.getAttribute("username");

if(username == null){
response.sendRedirect("login.jsp");
}
%>

<!DOCTYPE html><html><head>
    <title>User Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
</head><body><!-- ===== NAVBAR ===== --><div class="navbar"><div class="nav-links">
    <a href="user-dashboard.jsp">Dashboard</a>
    <a href="outlets.jsp">Outlets</a>
    <a href="track.jsp">Track Order</a>
    <a href="history.jsp">History</a>
</div>

<div>
    <a href="logout">Logout</a>
</div>

</div><!-- ===== MAIN CONTENT ===== --><div class="container"><div class="card">

    <h1>Welcome <%= username %></h1>
    <p style="color:#666; margin-bottom:25px;">
        Order food easily from your campus outlets
    </p>

    <div class="grid">

        <!-- ORDER FOOD -->
        <div class="box">
            <h3>🍽 Order Food</h3>
            <p>Browse outlets and place your order.</p>
            <a href="outlets.jsp" class="btn">View Outlets</a>
        </div>

        <!-- TRACK ORDER -->
        <div class="box">
            <h3>📦 Track Order</h3>
            <p>Track your current order status.</p>
            <a href="track.jsp" class="btn">Track Now</a>
        </div>

        <!-- ORDER HISTORY -->
        <div class="box">
            <h3>📜 Order History</h3>
            <p>View your previous orders.</p>
            <a href="history.jsp" class="btn">View History</a>
        </div>

    </div>

</div>

</div></body>
</html>