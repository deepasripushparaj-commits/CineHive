package com.movie;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AddMovieServlet")
public class AddMovieServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String movie = request.getParameter("movie");
        String theatre = request.getParameter("theatre");
        String time1 = request.getParameter("time1");
        String time2 = request.getParameter("time2");
        String time3 = request.getParameter("time3");
        String image = request.getParameter("image");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO movies(name, poster, theatre, show1, show2, show3) VALUES(?,?,?,?,?,?)"
            );

            ps.setString(1, movie);
            ps.setString(2, image);
            ps.setString(3, theatre);
            ps.setString(4, time1);
            ps.setString(5, time2);
            ps.setString(6, time3);

            int i = ps.executeUpdate();

            if (i > 0) {
                response.sendRedirect("admin.jsp?success=Movie Added");
            } else {
                response.getWriter().println("Failed to add movie");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println(e);
        }
    }
}