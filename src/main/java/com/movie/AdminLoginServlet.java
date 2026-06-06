package com.movie;

import java.io.IOException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {

        String user = req.getParameter("username"); // matches input name in JSP
        String pass = req.getParameter("password"); // matches input name in JSP

        // Hardcoded admin credentials for now
        if(user.equals("admin") && pass.equals("admin123")) {
            req.getSession().setAttribute("admin", user);
            res.sendRedirect("admin.jsp"); // your admin dashboard
        } else {
            // login failed
            res.sendRedirect("adminLogin.jsp?error=1");
        }
    }
}