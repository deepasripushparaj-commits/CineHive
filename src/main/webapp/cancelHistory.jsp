<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
String msg = request.getParameter("msg");
if("cancel_success".equals(msg)){
%>
    <h3 style="color:green; text-align:center;">✅ Ticket Cancelled Successfully!</h3>
<%
}
%>
<html>
<head>
<title>Cancel History</title>
<style>
body { background:#111; color:white; font-family:Arial; }
table { margin:auto; border-collapse:collapse; }
td, th { border:1px solid white; padding:10px; }
</style>
</head>

<body>

<h2 align="center">Cancelled Tickets</h2>

<table>
<tr>
<th>ID</th>
<th>User</th>
<th>Movie</th>
<th>Time</th>
<th>Date</th>
<th>Seat</th>
<th>Amount</th>
<th>Refund</th>
<th>Cancelled On</th>
</tr>

<%
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/cinehive","root","1234");

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM cancel_history");

    while(rs.next()){
%>

<tr>
<td><%= rs.getInt("id") %></td>
<td><%= rs.getString("username") %></td>
<td><%= rs.getString("movie") %></td>
<td><%= rs.getString("timing") %></td>
<td><%= rs.getString("booking_date") %></td>
<td><%= rs.getInt("seat_no") %></td>
<td>₹<%= rs.getInt("amount") %></td>
<td>₹<%= rs.getInt("refund_amount") %></td>
<td><%= rs.getString("cancel_date") %></td>
</tr>

<%
    }
}catch(Exception e){
    out.println(e);
}
%>

</table>

</body>
</html>