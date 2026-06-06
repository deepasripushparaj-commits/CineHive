package com.movie;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import jakarta.mail.*;
import jakarta.mail.internet.*;
import java.util.Properties;

@WebServlet("/ConfirmBookingServlet")
public class ConfirmBookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String username = request.getParameter("username");
        String movie = request.getParameter("movie");
        String time = request.getParameter("time");
        String date = request.getParameter("booking_date");
        String seats = request.getParameter("seat");
        String amountStr = request.getParameter("amount");

        // ✅ NEW: get email from form
        String email = request.getParameter("email");

        int amount = Integer.parseInt(amountStr);

        try {
            Connection con = DBConnection.getConnection();

            // ✅ Insert booking
            String[] seatArray = seats.split(",");
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO bookings(username, movie, timing, booking_date, seat_no, amount) VALUES(?,?,?,?,?,?)"
            );

            for (String seat : seatArray) {
                ps.setString(1, username);
                ps.setString(2, movie);
                ps.setString(3, time);
                ps.setString(4, date);
                ps.setInt(5, Integer.parseInt(seat));
                ps.setInt(6, amount / seatArray.length);
                ps.executeUpdate();
            }

            // ✅ SEND EMAIL (only if entered)
            if(email != null && !email.trim().isEmpty()){
                sendEmail(email, username, movie, time, date, seats, amount);
            } else {
                System.out.println("Email not provided");
            }

            // ✅ Forward
            request.setAttribute("username", username);
            request.setAttribute("movie", movie);
            request.setAttribute("time", time);
            request.setAttribute("date", date);
            request.setAttribute("seats", seats);
            request.setAttribute("amount", amount);

            RequestDispatcher rd = request.getRequestDispatcher("paymentSuccess.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }

    // ✅ EMAIL FUNCTION
    public void sendEmail(String toEmail, String username, String movie,
                          String time, String date, String seats, int amount) {

        final String fromEmail = "deepasripushparaj@gmail.com";  
        final String password = "odabchpwsxgqzzsp";  // Gmail App Password

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.debug", "true");

        Session session = Session.getInstance(props,
            new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(fromEmail, password);
                }
            });

        try {
            Message message = new MimeMessage(session);

            message.setFrom(new InternetAddress(fromEmail));

            // ✅ SEND TO USER ENTERED EMAIL
            message.setRecipients(
                Message.RecipientType.TO,
                InternetAddress.parse(toEmail)
            );

            message.setSubject("🎟 CineHive Booking Confirmation");

            message.setText(
                "Hello " + username + "\n\n" +
                "✅ Booking Confirmed!\n\n" +
                "Movie: " + movie + "\n" +
                "Time: " + time + "\n" +
                "Date: " + date + "\n" +
                "Seats: " + seats + "\n" +
                "Total Amount: ₹" + amount + "\n\n" +
                "Enjoy your show 🎬"
            );

            Transport.send(message);

            System.out.println("✅ Email sent to: " + toEmail);

        } catch (Exception e) {
            System.out.println("❌ Email failed");
            e.printStackTrace();
        }
    }
}