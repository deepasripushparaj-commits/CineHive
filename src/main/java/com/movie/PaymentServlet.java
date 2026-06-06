package com.movie;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;


    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {

        HttpSession session = req.getSession();

        String user = (String) session.getAttribute("user");
        String movie = req.getParameter("movie");
        String time = req.getParameter("time");
        String date = req.getParameter("date");
        String[] seats = req.getParameterValues("seats");

        int amount = 0;
        String seatList = "";

        try {
            if(seats != null){
                amount = seats.length * 150;

                for(String s : seats){
                    seatList += s + ",";
                }
            }

            // 👉 Redirect to PAYMENT PAGE (not ticket yet)
            res.sendRedirect("payment.jsp?movie="+movie+
                             "&time="+time+
                             "&date="+date+
                             "&amount="+amount+
                             "&seats="+seatList);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}