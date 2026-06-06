<%@ page import="java.sql.*,com.movie.DBConnection" %>
<%@ page session="true" %>
<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<html>
<head>
<title>View Movies</title>

<style>
body {
    background: #111;
    color: white;
    font-family: Arial;
}

/* GRID */
.container {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 25px;
    padding: 20px;
    width: 85%;
    margin: auto;
}

/* CARD */
.card {
    background: #222;
    padding: 15px;
    border-radius: 10px;
    text-align: center;
    box-shadow: 0 0 10px black;
    transition: 0.3s;
}

.card:hover {
    transform: scale(1.05);
}

/* IMAGE */
.card img {
    width: 200px;
    height: 250px;
    border-radius: 10px;
}

/* RADIO BUTTON */
.time {
    margin: 5px;
}

/* BUTTON */
button {
    background: orange;
    border: none;
    padding: 8px 12px;
    margin-top: 10px;
    cursor: pointer;
    border-radius: 5px;
    font-weight: bold;
}

button:hover {
    background: darkorange;
}
</style>

</head>
<body>

<h2 align="center">🎬 Movies</h2>

<div class="container">

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/cinehive","root","1234");

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM movies");

    while(rs.next()) {

        String name = rs.getString("name");
        String theatre = rs.getString("theatre");
        String img = rs.getString("poster");  // use poster column

        if(img == null || img.equals("")){
            img = "images/default.jpg"; // fallback image
        }
%>

<div class="card">

    <!-- IMAGE -->
    <img src="<%= img %>">

    <!-- MOVIE NAME -->
    <h3><%= name %></h3>

    <!-- THEATRE -->
    <p>🏢 <%= theatre %></p>

    <!-- FORM -->
    <form action="seats.jsp" method="post">

        <input type="hidden" name="movie" value="<%= name %>">
        <input type="hidden" name="theatre" value="<%= theatre %>">

        <!-- TIME SELECT -->
        <div class="time">
            <input type="radio" name="time" value="<%= rs.getString("show1") %>" required>
            <%= rs.getString("show1") %>
        </div>

        <div class="time">
            <input type="radio" name="time" value="<%= rs.getString("show2") %>">
            <%= rs.getString("show2") %>
        </div>

        <div class="time">
            <input type="radio" name="time" value="<%= rs.getString("show3") %>">
            <%= rs.getString("show3") %>
        </div>

        <!-- BOOK BUTTON -->
        <button type="submit">Book Now</button>

    </form>

</div>

<%
    }
} catch(Exception e) {
    out.println("<h3 style='color:red;'>Error: "+e+"</h3>");
}
%>

</div>

</body>
</html>