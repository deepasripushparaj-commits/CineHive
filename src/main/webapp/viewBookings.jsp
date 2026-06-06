<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,com.movie.DBConnection" %>
<%@ page session="true" %>
<%@ page import="java.sql.*" %>
<html>
<head>
<title>View Bookings</title>

<style>
body {
    background: #111;
    color: white;
    font-family: Arial;
}

h2 {
    text-align: center;
}

table {
    width: 90%;
    margin: auto;
    border-collapse: collapse;
    background: #222;
}

th, td {
    padding: 10px;
    border: 1px solid white;
    text-align: center;
}

th {
    background: orange;
}

button {
    padding: 6px 10px;
    border: none;
    cursor: pointer;
    border-radius: 5px;
}

.refund-btn {
    background: red;
    color: white;
}
</style>

</head>
<body>

<h2>🎟️ Bookings List</h2>

<table>
<tr>
    <th>ID</th>
    <th>User</th>
    <th>Movie</th>
    <th>Seat</th>
    <th>Action</th>
</tr>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/cinehive","root","1234");

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM bookings");

    while(rs.next()) {
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("username") %></td>
    <td><%= rs.getString("movie") %></td>

    <!-- ✅ FIXED HERE -->
    <td><%= rs.getString("seat_no") %></td>

    <td>
        <a href="processRefund.jsp?bookingId=<%= rs.getInt("id") %>">
            <button class="refund-btn">Process Refund</button>
        </a>
    </td>
</tr>

<%
    }
} catch(Exception e) {
    out.println("<h3 style='color:red;'>Error: "+e+"</h3>");
}
%>

</table>

</body>
</html>