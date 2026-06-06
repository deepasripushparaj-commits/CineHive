<%@ page import="java.sql.*, com.movie.DBConnection" %>
<%@ page session="true" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<html>
<head>
<title>Refunds</title>

<style>
body {
    background:#111;
    color:white;
    font-family:Arial;
    text-align:center;
}

h2 {
    margin-top:20px;
}

table {
    margin:auto;
    border-collapse:collapse;
    width:60%;
    background:#222;
}

td, th {
    border:1px solid white;
    padding:12px;
}

th {
    background:orange;
}

tr:hover {
    background:#333;
}

.back-btn {
    margin-top:20px;
    padding:10px 15px;
    background:orange;
    border:none;
    cursor:pointer;
    border-radius:5px;
}
</style>

</head>

<body>

<h2>💰 Refund History</h2>

<table>
<tr>
    <th>ID</th>
    <th>User</th>
    <th>Amount</th>
</tr>

<%
boolean hasData = false;

try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/cinehive","root","1234");

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM refunds");

    while(rs.next()){
        hasData = true;
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("username") %></td>
    <td>₹<%= rs.getInt("amount") %></td>
</tr>

<%
    }

    if(!hasData){
%>
<tr>
    <td colspan="3">No refunds available</td>
</tr>
<%
    }

}catch(Exception e){
    out.println("<h3 style='color:red;'>Error: "+e+"</h3>");
}
%>

</table>

<!-- 🔙 BACK BUTTON -->
<br>
<a href="admin.jsp">
    <button class="back-btn">⬅ Back to Dashboard</button>
</a>

</body>
</html>