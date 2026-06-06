<%@ page session="true" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
String username = (String) session.getAttribute("username");
if(username != null){
    response.sendRedirect("movies.jsp"); // already logged in
    return;
}
%>
<!DOCTYPE html>
<html>
<body style="background:#111;color:white;text-align:center;font-family:Arial;">
<h2>Login</h2>

<%
String error = request.getParameter("error");
if(error != null){
%>
<p style="color:red;"><%=error %></p>
<%
}
%>

<form action="LoginServlet" method="post">
    Username: <input type="text" name="username" required><br><br>
    Password: <input type="password" name="password" required><br><br>
    <button type="submit">Login</button>
</form>

<p>New user? <a href="register.jsp" style="color:yellow;">Register here</a></p>
</body>
</html>