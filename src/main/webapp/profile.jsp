<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*,com.movie.DBConnection"%>
<%@ page session="true" %>

<%
String username = (String) session.getAttribute("username");

if(username == null){
    response.sendRedirect("login.jsp");
    return;
}

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM bookings WHERE username=?"
);
ps.setString(1, username);

ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Bookings</title>

<style>
body {
    background:#111;
    color:white;
    font-family:Arial;
    text-align:center;
}

h2 {
    margin-top:20px;
    color:orange;
}

.container {
    width:80%;
    margin:auto;
}

.card {
    background:#222;
    padding:15px;
    margin:15px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(255,255,255,0.2);
}

button {
    padding:8px 15px;
    border:none;
    border-radius:5px;
    cursor:pointer;
    margin-top:10px;
}

.cancel-btn {
    background:red;
    color:white;
}

.cancel-btn:hover {
    background:darkred;
}

.back-btn {
    background:green;
    color:white;
}
</style>
</head>

<body>

<h2>🎟 My Bookings</h2>

<div class="container">

<%
boolean hasData = false;

while(rs.next()){
    hasData = true;
%>

<div class="card">

<p><b>Movie:</b> <%= rs.getString("movie") %></p>
<p><b>Time:</b> <%= rs.getString("timing") %></p>
<p><b>Date:</b> <%= rs.getString("booking_date") %></p>
<p><b>Seat:</b> <%= rs.getInt("seat_no") %></p>
<p><b>Amount:</b> ₹<%= rs.getInt("amount") %></p>

<!-- ✅ CANCEL BUTTON -->
<a href="CancelBookingServlet?id=<%= rs.getInt("id") %>">
    <button class="cancel-btn">Cancel Ticket</button>
</a>

</div>

<%
}

if(!hasData){
%>

<h3>No bookings found</h3>

<%
}
%>

<br>

<a href="movies.jsp">
    <button class="back-btn">Back to Movies</button>
</a>

</div>

</body>
</html>