<%
String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="form-container">

    <h2>Admin Login</h2>

    <% if("invalid".equals(msg)) { %>
        <p class="error-msg">Invalid credentials</p>
    <% } %>

    <!-- ✅ IMPORTANT ACTION -->
    <form action="admin-login" method="post">

        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>

        <button type="submit">Login</button>

    </form>

</div>

</body>
</html>