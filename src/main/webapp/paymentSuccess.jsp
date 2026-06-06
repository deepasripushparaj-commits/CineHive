<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String username = (String) request.getAttribute("username");
    String movie = (String) request.getAttribute("movie");
    String time = (String) request.getAttribute("time");
    String date = (String) request.getAttribute("date");
    String seats = (String) request.getAttribute("seats");
    int amount = (Integer) request.getAttribute("amount");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Success - CineHive</title>
<style>
body { background:#111; color:white; font-family:Arial; text-align:center; padding:30px;}
h2 { color:#0f0; }
p { font-size:18px; }
button { padding:10px 20px; border:none; border-radius:5px; cursor:pointer; background:red; color:white; margin-top:20px; }
button:hover { background:darkred; }
</style>
</head>
<body>

<h2>💳 Payment Successful!</h2>
<p><b>Name:</b> <%=username%></p>
<p><b>Movie:</b> <%=movie%></p>
<p><b>Time:</b> <%=time%></p>
<p><b>Date:</b> <%=date%></p>
<p><b>Seats:</b> <%=seats%></p>
<p><b>Total Amount:</b> ₹<%=amount%></p>

<form action="movies.jsp">
    <button type="submit">Back to Movies</button>
</form>
<form action="profile.jsp" method="get" style="display:inline;">
    <button type="submit">Go to Profile</button>
</form>

</body>
</html>