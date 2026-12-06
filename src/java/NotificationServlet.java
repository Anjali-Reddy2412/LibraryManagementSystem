package com.smartlibrary.servlets;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/NotificationServlet")
public class NotificationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Notification model
    public static class Notification {
        public int id;
        public String title;
        public String message;
        public Timestamp date;
        public String status;

        public Notification(int id, String title, String message, Timestamp date, String status) {
            this.id = id;
            this.title = title;
            this.message = message;
            this.date = date;
            this.status = status;
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String rollno = (String) session.getAttribute("rollno");

        if (rollno == null) {
            response.sendRedirect("studentlogin.jsp");
            return;
        }

        ArrayList<Notification> notifications = new ArrayList<>();

        try {
           String url = System.getenv("LIBRARY_DB_URL");
String dbUser = System.getenv("LIBRARY_DB_USER");
String dbPassword = System.getenv("LIBRARY_DB_PASSWORD");

Connection con = DriverManager.getConnection(url, dbUser, dbPassword);

            // Fetch notifications
            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM notifications WHERE rollno=? ORDER BY date DESC");
            ps.setString(1, rollno);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                notifications.add(new Notification(
                        rs.getInt("notification_id"),
                        rs.getString("title"),
                        rs.getString("message"),
                        rs.getTimestamp("date"),
                        rs.getString("status")
                ));
            }

            rs.close();
            ps.close();

            // Mark all unread notifications as read
            PreparedStatement updatePs = con.prepareStatement(
                    "UPDATE notifications SET status='Read' WHERE rollno=? AND status='Unread'");
            updatePs.setString(1, rollno);
            updatePs.executeUpdate();
            updatePs.close();

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
        }

        request.setAttribute("notifications", notifications);
        request.getRequestDispatcher("notifications.jsp").forward(request, response);
    }
}