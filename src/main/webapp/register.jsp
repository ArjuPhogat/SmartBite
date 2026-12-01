<%
String msg=request.getParameter("msg");
%>

<!DOCTYPE html>
<html>

<head>

<title>User Registration</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="form-container">

<h2>Create Account</h2>

<% if("exists".equals(msg)){ %>

<p class="error-msg">Account already exists</p>

<% } %>

<form action="register" method="post">

<input type="text" name="username" placeholder="Username" required>

<input type="password" name="password" placeholder="Password" required>

<button type="submit">Register</button>

</form>

<p>

Already have an account?

<a href="login.jsp">Login</a>

</p>

</div>

</body>
</html>