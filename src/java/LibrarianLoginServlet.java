package com.smartlibrary.servlets;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LibrarianLoginServlet")
public class LibrarianLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            String url = System.getenv("LIBRARY_DB_URL");
String dbUser = System.getenv("LIBRARY_DB_USER");
String dbPassword = System.getenv("LIBRARY_DB_PASSWORD");

Connection con = DriverManager.getConnection(url, dbUser, dbPassword);

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM librarian_master WHERE username=? AND password=?"
            );
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                // Successful login
                HttpSession session = request.getSession();
                session.setAttribute("username", username); // store username in session

                response.sendRedirect("LibrarianDashboard.jsp");
            } else {
                // Invalid login
                response.sendRedirect("librarianlogin.jsp?error=invalid");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database error: " + e.getMessage());
        }
    }
}