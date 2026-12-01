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
<title>UPI Payment</title>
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

<h2>Pay via UPI</h2>

<p class="payment-info">
Scan QR from delivery partner using PhonePe / GPay / Paytm  
or click below to open UPI app.
</p>

<!-- 🔥 OPEN UPI APP BUTTON -->
<a href="upi://pay?pa=demo@upi&pn=SmartBite&am=100&cu=INR">
<button type="button">Open UPI App</button>
</a>

<br><br>

<!-- 🔥 CONFIRM PAYMENT -->
<form action="payment-success.jsp" method="post">

<input type="hidden" name="name" value="<%=name%>">
<input type="hidden" name="room" value="<%=room%>">
<input type="hidden" name="phone" value="<%=phone%>">
<input type="hidden" name="item" value="<%=item%>">
<input type="hidden" name="outlet" value="<%=outlet%>">

<input type="hidden" name="payment" value="ONLINE">

<button type="submit" class="btn">I Have Paid</button>

</form>

</div>

</div>

</body>
</html>