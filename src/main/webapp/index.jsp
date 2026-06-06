<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
<title>CineHive</title>

<style>
body {
    margin:0;
    font-family:Arial;
    background:#111;
    color:white;
}

/* NAVBAR */
.nav {
    display:flex;
    justify-content:space-between;
    padding:10px;
    background:black;
}
.nav a {
    color:white;
    margin:10px;
    text-decoration:none;
}

/* HERO */
.hero {
    text-align:center;
    padding:80px;
}

.hero h1 {
    font-size:40px;
    margin-bottom:20px;
}

button {
    padding:10px 20px;
    background:orange;
    border:none;
    margin:10px;
    cursor:pointer;
}

/* MOVIE SCROLL */
.movie-section {
    padding:20px;
}

.movie-section h2 {
    text-align:center;
    margin-bottom:20px;
}

.scroll-container {
    display:flex;
    overflow-x:auto;
    gap:20px;
    padding:10px;
}

.scroll-container::-webkit-scrollbar {
    height:8px;
}
.scroll-container::-webkit-scrollbar-thumb {
    background:orange;
    border-radius:10px;
}

.movie-card {
    min-width:180px;
    background:#222;
    border-radius:10px;
    padding:10px;
    text-align:center;
}

.movie-card img {
    width:100%;
    height:220px;
    border-radius:10px;
}

.movie-card h4 {
    margin-top:10px;
}
</style>

</head>
<body>

<div class="nav">
    <img src="images/cinehive.png" height="50">
    <div>
        <a href="index.jsp">Home</a>
        <a href="movies.jsp">Movies</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
        <a href="admin.jsp">Admin</a>
    </div>
</div>

<!-- HERO -->
<div class="hero">
    <!-- ✅ TEXT CHANGED -->
    <h1>Welcome to CineHive 🎬</h1>

    <button onclick="location.href='register.jsp'">Register</button>
    <button onclick="location.href='login.jsp'">Login</button>
</div>

<!-- ✅ SCROLLING MOVIES -->
<div class="movie-section">
    <h2>Now Showing</h2>

    <div class="scroll-container">

        <div class="movie-card">
            <img src="images/hinanna.jpg">
            <h4>Hi Nanna</h4>
        </div>

        <div class="movie-card">
            <img src="images/ohmykadavule.jpg">
            <h4>Oh My Kadavule</h4>
        </div>

        <div class="movie-card">
            <img src="images/sitaramam.jpg">
            <h4>Sita Ramam</h4>
        </div>

        <div class="movie-card">
            <img src="images/maara.jpg">
            <h4>Maara</h4>
        </div>

        <div class="movie-card">
            <img src="images/youth.jpg">
            <h4>Youth</h4>
        </div>

    </div>
</div>

</body>
</html>