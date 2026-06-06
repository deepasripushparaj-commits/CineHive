<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - CineHive</title>
<style>
body { font-family: Arial; background:#111; color:white; text-align:center; }
input { padding:8px; margin:5px; border-radius:5px; border:none; }
button { padding:10px 20px; background:red; color:white; border:none; border-radius:5px; cursor:pointer; }
button:hover { background:darkred; }
</style>
</head>
<body>

<h2>Register</h2>
<form action="RegisterServlet" method="post">
    Username: <input type="text" name="username" required><br>
    Password: <input type="password" name="password" required><br>
    Email: <input type="email" name="email" required><br>
    Phone: <input type="text" name="phone" required><br>
    <button type="submit">Register</button>
</form>

<p>Already have an account? <a href="login.jsp" style="color:yellow;">Login</a></p>
</body>
</html>