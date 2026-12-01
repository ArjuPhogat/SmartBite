<%
String item = request.getParameter("item");
String outlet = request.getParameter("outlet");
String name = request.getParameter("name");
String room = request.getParameter("room");
String phone = request.getParameter("phone");
%>

<!DOCTYPE html>
<html>

<head>
<title>Processing Payment</title>
<link rel="stylesheet" href="css/style.css">

<script>
window.onload = function(){
    document.getElementById("autoForm").submit();
}
</script>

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

<div class="success-box">

<h2>Payment Successful</h2>
<p>Placing your order...</p>

<form id="autoForm" action="order" method="post">

<input type="hidden" name="item" value="<%=item%>">
<input type="hidden" name="outlet" value="<%=outlet%>">
<input type="hidden" name="name" value="<%=name%>">
<input type="hidden" name="room" value="<%=room%>">
<input type="hidden" name="phone" value="<%=phone%>">
<input type="hidden" name="payment" value="ONLINE">

</form>

</div>

</div>

</body>
</html>
