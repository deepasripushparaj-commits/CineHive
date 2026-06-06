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
<title>Admin Dashboard - CineHive</title>

<style>
body {
    margin:0;
    font-family: Arial;
    background:#111;
    color:white;
}

/* Header */
.header {
    background:black;
    padding:15px;
    text-align:center;
    font-size:24px;
    font-weight:bold;
    border-bottom:2px solid red;
}

/* Container */
.container {
    display:flex;
    height:90vh;
}

/* Sidebar */
.sidebar {
    width:220px;
    background:#000;
    padding-top:20px;
    border-right:2px solid red;
}

.sidebar a {
    display:block;
    padding:15px;
    color:white;
    text-decoration:none;
    border-bottom:1px solid #333;
}

.sidebar a:hover {
    background:red;
}

/* Content */
.content {
    flex:1;
    padding:30px;
    text-align:center;
}

.card-container {
    display:flex;
    justify-content:center;
    flex-wrap:wrap;
    gap:20px;
}

.card {
    background:#222;
    padding:25px;
    border-radius:10px;
    width:200px;
    text-align:center;
    box-shadow:0 0 10px black;
}

.card h3 {
    margin-bottom:15px;
}

.card button {
    padding:10px;
    border:none;
    background:red;
    color:white;
    border-radius:5px;
    cursor:pointer;
}

.card button:hover {
    background:darkred;
}
</style>

</head>

<body>

<div class="header">
    🎬 CineHive Admin Dashboard
</div>

<div class="container">

    <!-- Sidebar -->
    <div class="sidebar">
        <a href="admin.jsp">🏠 Dashboard</a>
        <a href="addMovie.jsp">➕ Add Movie</a>
        <a href="viewMovies.jsp">🎬 View Movies</a>
        <a href="viewBookings.jsp">📋 View Bookings</a>
        <a href="adminRefunds.jsp">💰 View Refunds</a>
        <a href="logout.jsp">🚪 Logout</a>
    </div>

    <!-- Content -->
    <div class="content">
        <h2>Welcome Admin 👨‍💼</h2>

        <div class="card-container">

            <div class="card">
                <h3>Add Movie</h3>
                <form action="addMovie.jsp">
                    <button>Add</button>
                </form>
            </div>

            <div class="card">
                <h3>View Movies</h3>
                <form action="viewMovies.jsp">
                    <button>View</button>
                </form>
            </div>

            <div class="card">
                <h3>Bookings</h3>
                <form action="viewBookings.jsp">
                    <button>View</button>
                </form>
            </div>

            <div class="card">
                <h3>Refunds</h3>
                <form action="adminRefunds.jsp">
                    <button>View</button>
                </form>
            </div>

        </div>
    </div>

</div>

</body>
</html>