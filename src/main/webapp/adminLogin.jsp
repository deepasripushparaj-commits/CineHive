<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.movie.DBConnection" %>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login - CineHive</title>
<style>
body { background:#111; color:white; font-family:Arial; text-align:center; }
form { background:#222; display:inline-block; padding:30px; border-radius:10px; margin-top:100px; }
input { padding:8px; margin:10px 0; width:200px; border-radius:5px; border:none; }
button { padding:10px 20px; background:red; color:white; border:none; border-radius:5px; cursor:pointer; }
button:hover { background:darkred; }
</style>
</head>
<body>

<h2>👨‍💼 Admin Login</h2>

<form method="post" action="AdminLoginServlet">
    Username:<br>
    <input type="text" name="username" required><br>
    Password:<br>
    <input type="password" name="password" required><br>
    <button type="submit">Login</button>
</form>

<% if(request.getParameter("error") != null) { %>
    <p style="color:red;">Invalid credentials. Try again!</p>
<% } %>

<p><a href="index.jsp" style="color:yellow;">Back to Home</a></p>

</body>
</html>