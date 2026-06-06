package com.movie;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;


    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            // Use correct table name: customers
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM customers WHERE username=? AND password=? LIMIT 1"
            );
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                // Login successful
                HttpSession session = request.getSession();
                session.setAttribute("username", username);

                response.sendRedirect("movies.jsp"); // go to movies page
            } else {
                // Login failed
                response.sendRedirect("login.jsp?error=Invalid+Username+or+Password");
            }

            rs.close();
            ps.close();
            con.close();

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=Server+Error");
        }
    }
}