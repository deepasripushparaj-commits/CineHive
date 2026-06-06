<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,com.movie.DBConnection" %>

<h2>📋 All Bookings</h2>

<%
Connection con = DBConnection.getConnection();
PreparedStatement ps = con.prepareStatement("SELECT * FROM bookings");
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>

<div style="border:1px solid black; padding:10px; margin:10px;">
User: <%=rs.getString("username")%> |
Movie: <%=rs.getString("movie")%> |
Seat: <%=rs.getInt("seat_no")%> |
Amount: ₹<%=rs.getInt("amount")%>
</div>

<%
}
%>