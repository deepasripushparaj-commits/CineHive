package com.movie;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/CancelBookingServlet")
public class CancelBookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        // ✅ Check if ID is present
        if (idParam == null || idParam.isEmpty()) {
            response.getWriter().println("❌ Booking ID missing");
            return;
        }

        int bookingId = Integer.parseInt(idParam);

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = DBConnection.getConnection();

            // 1️⃣ Get booking details
            ps = con.prepareStatement("SELECT * FROM bookings WHERE id=?");
            ps.setInt(1, bookingId);
            rs = ps.executeQuery();

            if (rs.next()) {

                String username = rs.getString("username");
                String movie = rs.getString("movie");
                String timing = rs.getString("timing");
                String date = rs.getString("booking_date");
                int seat = rs.getInt("seat_no");
                int amount = rs.getInt("amount");

                int refund = amount / 2; // 50% refund

                // 2️⃣ Insert into cancel_history
                PreparedStatement insert = con.prepareStatement(
                    "INSERT INTO cancel_history(username, movie, timing, booking_date, seat_no, amount, refund_amount) VALUES(?,?,?,?,?,?,?)"
                );

                insert.setString(1, username);
                insert.setString(2, movie);
                insert.setString(3, timing);
                insert.setString(4, date);
                insert.setInt(5, seat);
                insert.setInt(6, amount);
                insert.setInt(7, refund);

                int inserted = insert.executeUpdate();

                // 3️⃣ Delete from bookings only if insert success
                if (inserted > 0) {
                    PreparedStatement delete = con.prepareStatement(
                        "DELETE FROM bookings WHERE id=?"
                    );
                    delete.setInt(1, bookingId);
                    delete.executeUpdate();
                }

                // 4️⃣ Redirect with success message
                response.sendRedirect("cancelHistory.jsp?msg=cancel_success");

            } else {
                response.getWriter().println("❌ Booking not found");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}