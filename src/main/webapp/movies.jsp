<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.time.LocalDate" %>

<%
    String username = (String) session.getAttribute("username");
    if(username == null){
        response.sendRedirect("login.jsp");
        return;
    }

    String date = LocalDate.now().toString(); // default today
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movies - CineHive</title>
<style>
body { font-family:Arial; background:#111; color:white; text-align:center; }
.container { display:flex; flex-wrap:wrap; justify-content:center; }
.movie { margin:20px; padding:15px; background:#222; border-radius:10px; width:260px; }
img { width:200px; height:250px; border-radius:10px; }
h3 { margin:10px 0 5px 0; }
.theatre { font-weight:bold; color:yellow; margin-top:5px; }
button { background:red; color:white; padding:8px 14px; border:none; margin:5px 0; cursor:pointer; border-radius:5px; }
button:hover { background:darkred; }
label { display:block; margin:3px; cursor:pointer; }
input[type="radio"] { margin-right:6px; }
</style>
</head>
<body>

<h1>🎬 Welcome, <%=username%></h1>
<p><a href="profile.jsp" style="color:yellow;">Go to Profile</a></p>

<div class="container">

<%-- Movie 1 --%>
<div class="movie">
    <img src="images/hinanna.jpg">
    <h3>Hi Nanna</h3>
    <div class="theatre">Theatre: Galaxy Cinema</div>

    <form action="seats.jsp" method="post">
        <input type="hidden" name="movie" value="Hi Nanna">
        <input type="hidden" name="theatre" value="Galaxy Cinema">
        <input type="hidden" name="date" value="<%=date%>">

        <label><input type="radio" name="time" value="10:00 AM" required> 10:00 AM</label>
        <label><input type="radio" name="time" value="2:00 PM"> 2:00 PM</label>
        <label><input type="radio" name="time" value="6:00 PM"> 6:00 PM</label>

        <button type="submit">Book Now</button>
    </form>
</div>

<%-- Movie 2 --%>
<div class="movie">
    <img src="images/ohmykadavule.jpg">
    <h3>Oh My Kadavule</h3>
    <div class="theatre">Theatre: PVR Cinemas</div>

    <form action="seats.jsp" method="post">
        <input type="hidden" name="movie" value="Oh My Kadavule">
        <input type="hidden" name="theatre" value="PVR Cinemas">
        <input type="hidden" name="date" value="<%=date%>">

        <label><input type="radio" name="time" value="10:00 AM" required> 10:00 AM</label>
        <label><input type="radio" name="time" value="2:00 PM"> 2:00 PM</label>
        <label><input type="radio" name="time" value="6:00 PM"> 6:00 PM</label>

        <button type="submit">Book Now</button>
    </form>
</div>

<%-- Movie 3 --%>
<div class="movie">
    <img src="images/sitaramam.jpg">
    <h3>Sita Ramam</h3>
    <div class="theatre">Theatre: Cinepolis</div>

    <form action="seats.jsp" method="post">
        <input type="hidden" name="movie" value="Sita Ramam">
        <input type="hidden" name="theatre" value="Cinepolis">
        <input type="hidden" name="date" value="<%=date%>">

        <label><input type="radio" name="time" value="10:00 AM" required> 10:00 AM</label>
        <label><input type="radio" name="time" value="2:00 PM"> 2:00 PM</label>
        <label><input type="radio" name="time" value="6:00 PM"> 6:00 PM</label>

        <button type="submit">Book Now</button>
    </form>
</div>

<%-- Movie 4 --%>
<div class="movie">
    <img src="images/maara.jpg">
    <h3>Maara</h3>
    <div class="theatre">Theatre: Forum Mall</div>

    <form action="seats.jsp" method="post">
        <input type="hidden" name="movie" value="Maara">
        <input type="hidden" name="theatre" value="Forum Mall">
        <input type="hidden" name="date" value="<%=date%>">

        <label><input type="radio" name="time" value="10:00 AM" required> 10:00 AM</label>
        <label><input type="radio" name="time" value="2:00 PM"> 2:00 PM</label>
        <label><input type="radio" name="time" value="6:00 PM"> 6:00 PM</label>

        <button type="submit">Book Now</button>
    </form>
</div>

<%-- Movie 5 --%>
<div class="movie">
    <img src="images/youth.jpg">
    <h3>Youth</h3>
    <div class="theatre">Theatre: INOX</div>

    <form action="seats.jsp" method="post">
        <input type="hidden" name="movie" value="Youth">
        <input type="hidden" name="theatre" value="INOX">
        <input type="hidden" name="date" value="<%=date%>">

        <label><input type="radio" name="time" value="10:00 AM" required> 10:00 AM</label>
        <label><input type="radio" name="time" value="2:00 PM"> 2:00 PM</label>
        <label><input type="radio" name="time" value="6:00 PM"> 6:00 PM</label>

        <button type="submit">Book Now</button>
    </form>
</div>

</div>
</body>
</html>