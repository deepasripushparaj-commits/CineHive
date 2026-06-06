<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,com.movie.DBConnection"%>
<%@ page session="true" %>

<%
String username = (String) session.getAttribute("username");

String bookingIdStr = request.getParameter("bookingId");
if(bookingIdStr == null){
    out.println("<h2 style='color:red;'>Booking ID not provided!</h2>");
    return;
}

int bookingId = Integer.parseInt(bookingIdStr);

Connection con = DBConnection.getConnection();

// 1️⃣ Get booking details
PreparedStatement ps = con.prepareStatement("SELECT * FROM bookings WHERE id=?");
ps.setInt(1, bookingId);
ResultSet rs = ps.executeQuery();

if(!rs.next()){
    out.println("<h2 style='color:red;'>Booking not found!</h2>");
    return;
}

// Get values
String movie = rs.getString("movie");
String time = rs.getString("timing");
String date = rs.getString("booking_date");
int seat = rs.getInt("seat_no");
int amount = rs.getInt("amount");

// Refund calculation
int refundAmount = amount / 2;

// 2️⃣ Insert into cancel_history ✅
PreparedStatement ps2 = con.prepareStatement(
    "INSERT INTO cancel_history(username, movie, timing, booking_date, seat_no, amount, refund_amount) VALUES(?,?,?,?,?,?,?)"
);

ps2.setString(1, username);
ps2.setString(2, movie);
ps2.setString(3, time);
ps2.setString(4, date);
ps2.setInt(5, seat);
ps2.setInt(6, amount);
ps2.setInt(7, refundAmount);

ps2.executeUpdate();

// 3️⃣ Delete booking ✅
PreparedStatement ps3 = con.prepareStatement("DELETE FROM bookings WHERE id=?");
ps3.setInt(1, bookingId);
ps3.executeUpdate();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Refund Successful</title>

<style>
body {
    background:#111;
    color:white;
    font-family:Arial;
    text-align:center;
    padding-top:50px;
}

.card {
    background:#222;
    padding:30px;
    border-radius:10px;
    width:350px;
    margin:auto;
    box-shadow:0 0 10px rgba(255,255,255,0.2);
}

h2 { color:orange; }

p { margin:8px; }

button {
    padding:10px 20px;
    background:red;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    margin:10px;
}

button:hover {
    background:darkred;
}
</style>
</head>

<body>

<div class="card">

<h2>❌ Ticket Cancelled</h2>

<p><b>Name:</b> <%= username %></p>
<p><b>Movie:</b> <%= movie %></p>
<p><b>Time:</b> <%= time %></p>
<p><b>Date:</b> <%= date %></p>
<p><b>Seat:</b> <%= seat %></p>
<p><b>Refund Amount:</b> ₹<%= refundAmount %></p>

<br>

<a href="movies.jsp">
    <button>Back to Movies</button>
</a>

<a href="profile.jsp">
    <button>Go to Profile</button>
</a>

</div>

</body>
</html>