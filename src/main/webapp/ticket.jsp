<%
String user = (String)session.getAttribute("user");

String movie = request.getParameter("movie");
String time = request.getParameter("time");
String date = request.getParameter("date");
String amount = request.getParameter("amount");
String seats = request.getParameter("seats");
%>

<h2>🎟️ Booking Confirmed</h2>

<p><b>Customer:</b> <%=user%></p>
<p><b>Movie:</b> <%=movie%></p>
<p><b>Time:</b> <%=time%></p>
<p><b>Date:</b> <%=date%></p>
<p><b>Seats:</b> <%=seats%></p>
<p><b>Amount:</b> ₹<%=amount%></p>

<br>

<a href="profile.jsp">Go to Profile</a>