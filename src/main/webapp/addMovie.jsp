<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page session="true" %>

<%
String admin = (String) session.getAttribute("admin");
if(admin == null){
    response.sendRedirect("adminLogin.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Movie - CineHive</title>

<style>
body {
    background:#111;
    color:white;
    font-family:Arial;
    text-align:center;
}

form {
    background:#222;
    display:inline-block;
    padding:30px;
    margin-top:80px;
    border-radius:10px;
}

input {
    padding:10px;
    margin:10px;
    width:250px;
    border:none;
    border-radius:5px;
}

button {
    padding:10px 20px;
    background:red;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

button:hover {
    background:darkred;
}

a {
    color:yellow;
    text-decoration:none;
}
</style>
</head>

<body>

<h1>🎬 Add Movie</h1>

<form action="AddMovieServlet" method="post">

    Movie Name:<br>
    <input type="text" name="movie" required><br>

    Theatre Name:<br>
    <input type="text" name="theatre" required><br>

    Show Time 1:<br>
    <input type="text" name="time1" placeholder="10:00 AM" required><br>

    Show Time 2:<br>
    <input type="text" name="time2" placeholder="2:00 PM" required><br>

    Show Time 3:<br>
    <input type="text" name="time3" placeholder="6:00 PM" required><br>

    Poster Image Path:<br>
    <input type="text" name="image" placeholder="images/movie.jpg" required><br>

    <button type="submit">Add Movie</button>

</form>

<br><br>
<a href="admin.jsp">⬅ Back to Dashboard</a>

</body>
</html>