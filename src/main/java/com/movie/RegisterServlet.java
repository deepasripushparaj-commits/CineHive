package com.movie;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO customers(username, phone, email, password) VALUES (?, ?, ?, ?)"
            );

            ps.setString(1, username);
            ps.setString(2, phone);
            ps.setString(3, email);
            ps.setString(4, password);

            int i = ps.executeUpdate();

            if (i > 0) {
                res.sendRedirect("login.jsp");
            } else {
                res.getWriter().println("Registration Failed ❌");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}