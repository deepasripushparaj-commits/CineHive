<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.movie.DBConnection" %>
<%@ page session="true" %>

<%
    String username = (String) session.getAttribute("username");
    if(username == null){
        response.sendRedirect("login.jsp");
        return;
    }

    String movie = request.getParameter("movie");
    String time = request.getParameter("time");
    String date = request.getParameter("date");
    if(date == null || date.isEmpty()){
        date = java.time.LocalDate.now().toString();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Select Seats - CineHive</title>

<style>
body { background:#111; color:white; font-family:Arial; text-align:center; }
h2 { margin-top:20px; }

.seat-container {
    display:grid;
    grid-template-columns: repeat(10, 45px);
    gap:12px;
    justify-content:center;
    margin-top:20px;
}

.seat {
    width:45px; height:45px;
    border-radius:8px;
    border:none;
    cursor:pointer;
    font-size:12px;
    font-weight:bold;
}

.available { background:green; }
.booked { background:red; cursor:not-allowed; }
.selected { background:orange; }

.row-label {
    grid-column: span 10;
    text-align:left;
    margin-left:10%;
    font-weight:bold;
}

button.pay {
    padding:10px 20px;
    background:red;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    margin-top:20px;
}

/* PAYMENT POPUP */
.popup {
    display:none;
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.8);
}

.popup-content {
    background:#222;
    width:300px;
    margin:100px auto;
    padding:20px;
    border-radius:10px;
}

input {
    width:90%;
    padding:8px;
    margin:5px;
}

.pay-btn {
    background:green;
    color:white;
    padding:10px;
    border:none;
    border-radius:5px;
    margin-top:10px;
    cursor:pointer;
}
</style>
</head>

<body>

<h2>🎟 Select Seats for "<%=movie%>" at <%=time%></h2>

<form id="dateForm" method="post">
    <label>Select Date: </label>
    <input type="date" id="bookingDate" name="date"
        value="<%=date%>"
        min="<%=java.time.LocalDate.now().toString()%>"
        onchange="document.getElementById('dateForm').submit()">

    <input type="hidden" name="movie" value="<%=movie%>">
    <input type="hidden" name="time" value="<%=time%>">
</form>

<%
    Connection con = DBConnection.getConnection();
    char row = 'A';
%>

<div class="seat-container">
<%
for(int i=1;i<=50;i++){
    if(i%10==1){
%>
    <div class="row-label">Row <%=row%></div>
<%
        row++;
    }

    boolean isBooked=false;
    PreparedStatement ps=con.prepareStatement(
        "SELECT * FROM bookings WHERE movie=? AND timing=? AND booking_date=? AND seat_no=?");
    ps.setString(1,movie);
    ps.setString(2,time);
    ps.setString(3,date);
    ps.setInt(4,i);

    ResultSet rs=ps.executeQuery();
    if(rs.next()){
        isBooked=true;
    }

    if(isBooked){
%>
    <button class="seat booked" disabled><%=i%></button>
<%
    } else {
%>
    <button type="button" class="seat available"
        onclick="selectSeat(this,<%=i%>)"><%=i%></button>
<%
    }
}
%>
</div>

<br>

<p>Selected Seats: <span id="totalSeats">0</span></p>
<p>Total Amount: ₹<span id="totalAmount">0</span></p>

<button class="pay" onclick="openPayment()">Pay Now</button>

<!-- PAYMENT POPUP -->
<div id="paymentPopup" class="popup">
    <div class="popup-content">

        <h3>Select Payment</h3>

        <button onclick="showCard()">💳 Card</button>
        <button onclick="showUPI()">📱 UPI</button>

        <div id="cardDiv" style="display:none;">
            <input type="text" placeholder="Card Number">
            <input type="text" placeholder="Expiry">
            <input type="text" placeholder="CVV">
        </div>

        <div id="upiDiv" style="display:none;">
            <input type="text" placeholder="Enter UPI ID">
        </div>

        <!-- ✅ EMAIL FIELD ADDED -->
        <input type="email" id="emailInput" placeholder="Enter Email" required>

        <!-- FINAL SUBMIT -->
        <form action="ConfirmBookingServlet" method="post" onsubmit="return validateEmail()">
            <input type="hidden" name="username" value="<%=username%>">
            <input type="hidden" name="movie" value="<%=movie%>">
            <input type="hidden" name="time" value="<%=time%>">
            <input type="hidden" name="booking_date" id="hiddenBookingDate" value="<%=date%>">
            <input type="hidden" name="seat" id="seatInput">
            <input type="hidden" name="amount" id="amountInput">

            <!-- hidden email field -->
            <input type="hidden" name="email" id="hiddenEmail">

            <button type="submit" class="pay-btn">Confirm Payment</button>
        </form>

    </div>
</div>

<script>
let selectedSeats = [];

function selectSeat(btn, seatNo){
    if(btn.classList.contains("selected")){
        btn.classList.remove("selected");
        selectedSeats = selectedSeats.filter(s => s !== seatNo);
    } else {
        btn.classList.add("selected");
        selectedSeats.push(seatNo);
    }

    document.getElementById("seatInput").value = selectedSeats.join(",");
    let total = selectedSeats.length * 150;

    document.getElementById("totalSeats").innerText = selectedSeats.length;
    document.getElementById("totalAmount").innerText = total;
    document.getElementById("amountInput").value = total;
}

function openPayment(){
    if(selectedSeats.length === 0){
        alert("Select seats first!");
        return;
    }
    document.getElementById("paymentPopup").style.display="block";
}

function showCard(){
    document.getElementById("cardDiv").style.display="block";
    document.getElementById("upiDiv").style.display="none";
}

function showUPI(){
    document.getElementById("upiDiv").style.display="block";
    document.getElementById("cardDiv").style.display="none";
}

function validateEmail(){
    let email = document.getElementById("emailInput").value;

    if(email === ""){
        alert("Enter Email!");
        return false;
    }

    document.getElementById("hiddenEmail").value = email;
    return true;
}

document.querySelector("form[action='ConfirmBookingServlet']")
.addEventListener("submit", function(){
    document.getElementById("hiddenBookingDate").value =
        document.getElementById("bookingDate").value;
});
</script>

</body>
</html>