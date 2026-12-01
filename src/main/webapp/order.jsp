<%
String item = request.getParameter("item");
String outlet = request.getParameter("outlet");
%>

<!DOCTYPE html>
<html>

<head>
<title>Place Order</title>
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

<div class="form-container">

<h2>Place Order</h2>

<form action="order" method="post">

<input type="text" name="name" placeholder="Name" required>
<input type="text" name="room" placeholder="Room No" required>

<input type="text" name="phone" placeholder="Phone Number"
pattern="[0-9]{10}" maxlength="10" required>

<input type="hidden" name="item" value="<%=item%>">
<input type="hidden" name="outlet" value="<%=outlet%>">

<!-- COD ONLY -->
<input type="hidden" name="payment" value="COD">

<button type="submit">Confirm Order</button>

</form>

</div>

</div>

</body>
</html>