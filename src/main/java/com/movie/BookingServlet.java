package com.movie;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.http.*;

public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;


    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {

        String movie = req.getParameter("movie");
        String seats = req.getParameter("seats");
        int amount = Integer.parseInt(req.getParameter("amount"));

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "insert into bookings(username,movie,seats,amount) values(?,?,?,?)");

            ps.setString(1, "user");
            ps.setString(2, movie);
            ps.setString(3, seats);
            ps.setInt(4, amount);

            ps.executeUpdate();

            res.sendRedirect("ticket.jsp?movie=" + movie + "&seats=" + seats);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}