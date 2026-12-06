package com.smartlibrary.servlets;

import java.io.IOException;
import java.sql.*;
import java.time.*;
import java.time.temporal.ChronoUnit;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/GenerateNotificationsServlet")
public class GenerateNotificationsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String rollno = (String) session.getAttribute("rollno");

        if (rollno == null) {
            response.sendRedirect("studentlogin.jsp");
            return;
        }

        try {
            String url = System.getenv("LIBRARY_DB_URL");
String dbUser = System.getenv("LIBRARY_DB_USER");
String dbPassword = System.getenv("LIBRARY_DB_PASSWORD");

Connection con = DriverManager.getConnection(url, dbUser, dbPassword);

            // Get all active reservations
            PreparedStatement ps = con.prepareStatement(
                    "SELECT r.reservation_id, r.book_id, r.reserve_date, r.expiry_date, b.title " +
                    "FROM reserved_books r JOIN books b ON r.book_id = b.book_id " +
                    "WHERE r.roll_no = ? AND r.status = 'Active'"
            );
            ps.setString(1, rollno);
            ResultSet rs = ps.executeQuery();

            PreparedStatement insertNotif = con.prepareStatement(
                    "INSERT INTO notifications(rollno, title, message) VALUES (?, ?, ?)"
            );

            PreparedStatement checkNotif = con.prepareStatement(
                    "SELECT * FROM notifications WHERE rollno=? AND title=? AND message=?"
            );

            LocalDateTime now = LocalDateTime.now();

            while (rs.next()) {
                int bookId = rs.getInt("book_id");
                int reservationId = rs.getInt("reservation_id");
                String title = rs.getString("title");
                Timestamp reserveTs = rs.getTimestamp("reserve_date");
                Timestamp expiryTs = rs.getTimestamp("expiry_date");
                LocalDateTime reserveDate = reserveTs.toLocalDateTime();
                LocalDateTime expiryDate = expiryTs.toLocalDateTime();

                // 1️⃣ 24-hour post-reservation reminder
                if(ChronoUnit.HOURS.between(reserveDate, now) >= 24 && 
                   ChronoUnit.HOURS.between(reserveDate, now) < 25) { // only once
                    String notifTitle = "Book Reserved";
                    String message = "You reserved '" + title + "' 24 hours ago.";

                    checkNotif.setString(1, rollno);
                    checkNotif.setString(2, notifTitle);
                    checkNotif.setString(3, message);
                    ResultSet rsCheck = checkNotif.executeQuery();
                    if(!rsCheck.next()){
                        insertNotif.setString(1, rollno);
                        insertNotif.setString(2, notifTitle);
                        insertNotif.setString(3, message);
                        insertNotif.executeUpdate();
                    }
                    rsCheck.close();
                }

                // 2️⃣ 2-hour before expiry reminder
                if(ChronoUnit.HOURS.between(now, expiryDate) <= 2 && 
                   ChronoUnit.HOURS.between(now, expiryDate) > 1) { // only once
                    String notifTitle = "Book Expiry Soon";
                    String message = "Your book '" + title + "' will expire in 2 hours.";

                    checkNotif.setString(1, rollno);
                    checkNotif.setString(2, notifTitle);
                    checkNotif.setString(3, message);
                    ResultSet rsCheck = checkNotif.executeQuery();
                    if(!rsCheck.next()){
                        insertNotif.setString(1, rollno);
                        insertNotif.setString(2, notifTitle);
                        insertNotif.setString(3, message);
                        insertNotif.executeUpdate();
                    }
                    rsCheck.close();
                }

                // 3️⃣ Overdue notification
                if(now.isAfter(expiryDate)) {
                    String notifTitle = "Book Overdue";
                    String message = "Your book '" + title + "' is overdue!";

                    checkNotif.setString(1, rollno);
                    checkNotif.setString(2, notifTitle);
                    checkNotif.setString(3, message);
                    ResultSet rsCheck = checkNotif.executeQuery();
                    if(!rsCheck.next()){
                        insertNotif.setString(1, rollno);
                        insertNotif.setString(2, notifTitle);
                        insertNotif.setString(3, message);
                        insertNotif.executeUpdate();
                    }
                    rsCheck.close();
                }
            }

            rs.close();
            ps.close();
            insertNotif.close();
            checkNotif.close();
            con.close();

            response.sendRedirect("notifications.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}