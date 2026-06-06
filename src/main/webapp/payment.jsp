<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
    // Get session username
    String username = (String) session.getAttribute("username");
    if(username == null){
        response.sendRedirect("login.jsp");
        return;
    }

    // Get booking details from request
    String movie = request.getParameter("movie");
    String time = request.getParameter("time");
    String date = request.getParameter("booking_date");
    String seats = request.getParameter("seat");
    String amount = request.getParameter("amount");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment Successful - CineHive</title>
<style>
body { background:#111; color:white; font-family:Arial; text-align:center; }
h2 { color:#00ff00; margin-top:30px; }
p { font-size:18px; margin:8px 0; }
button { padding:10px 20px; background:red; color:white; border:none; border-radius:5px; cursor:pointer; margin:10px; }
button:hover { background:darkred; }
a { text-decoration:none; color:white; }
</style>
</head>
<body>

<h2>💳 Payment Successful!</h2>

<p><strong>Name:</strong> <%= username %></p>
<p><strong>Movie:</strong> <%= movie %></p>
<p><strong>Time:</strong> <%= time %></p>
<p><strong>Date:</strong> <%= date %></p>
<p><strong>Seats:</strong> <%= seats %></p>
<p><strong>Total Amount:</strong> ₹<%= amount %></p>

<!-- Navigation buttons -->
<form action="movies.jsp" method="get" style="display:inline;">
    <button type="submit">Back to Movies</button>
</form>

<form action="profile.jsp" method="get" style="display:inline;">
    <button type="submit">Go to Profile</button>
</form>

</body>
</html>