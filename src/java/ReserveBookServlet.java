import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ReserveBookServlet")
public class ReserveBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String rollno = (String) session.getAttribute("rollno");
        String bookId = request.getParameter("bookId");

        try {

            Connection con = DBConnection.getConnection();

            // 1️⃣ Check max 3 books
            PreparedStatement countPs = con.prepareStatement(
                    "SELECT COUNT(*) FROM reserved_books WHERE roll_no=? AND status='Active'"
            );
            countPs.setString(1, rollno);
            ResultSet countRs = countPs.executeQuery();
            if (countRs.next()) {
                int count = countRs.getInt(1);
                if (count >= 3) {
                    response.sendRedirect("Reservebook.jsp?msg=maxbooks");
                    return;
                }
            }

            // 2️⃣ Get book title
            PreparedStatement titlePs = con.prepareStatement(
                    "SELECT title FROM books WHERE book_id=?"
            );
            titlePs.setString(1, bookId);
            ResultSet titleRs = titlePs.executeQuery();
            String title = "";
            if (titleRs.next()) {
                title = titleRs.getString("title");
            }

            // 3️⃣ Check duplicate title
            PreparedStatement sameTitlePs = con.prepareStatement(
                    "SELECT b.title FROM reserved_books r JOIN books b ON r.book_id=b.book_id WHERE r.roll_no=? AND b.title=? AND r.status='Active'"
            );
            sameTitlePs.setString(1, rollno);
            sameTitlePs.setString(2, title);
            ResultSet sameTitleRs = sameTitlePs.executeQuery();
            if (sameTitleRs.next()) {
                response.sendRedirect("Reservebook.jsp?msg=sametitle");
                return;
            }

            // 4️⃣ Check availability
            PreparedStatement ps = con.prepareStatement(
                    "SELECT available FROM books WHERE book_id=?"
            );
            ps.setString(1, bookId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                int available = rs.getInt("available");
                if (available <= 0) {
                    response.sendRedirect("Reservebook.jsp?msg=notavailable");
                    return;
                }
            }

            // 5️⃣ Insert reservation
            PreparedStatement insert = con.prepareStatement(
                    "INSERT INTO reserved_books(roll_no, book_id, reserve_date, expiry_date, status) " +
                    "VALUES(?, ?, NOW(), DATE_ADD(NOW(), INTERVAL 48 HOUR), 'Active')",
                    Statement.RETURN_GENERATED_KEYS
            );
            insert.setString(1, rollno);
            insert.setString(2, bookId);
            insert.executeUpdate();

            // ✅ Get reservation_id for this reservation
            ResultSet generatedKeys = insert.getGeneratedKeys();
            int reservationId = 0;
            if (generatedKeys.next()) {
                reservationId = generatedKeys.getInt(1);
            }

            // 6️⃣ Create notification
            PreparedStatement notifPs = con.prepareStatement(
                    "INSERT INTO notifications (rollno, title, message) VALUES (?, ?, ?)"
            );
            notifPs.setString(1, rollno);
            notifPs.setString(2, "Book Reserved");
            notifPs.setString(3, "You have successfully reserved the book: " + title);
            notifPs.executeUpdate();
            notifPs.close();

            // 7️⃣ Get expiry time
            PreparedStatement ps3 = con.prepareStatement(
                    "SELECT expiry_date FROM reserved_books WHERE reservation_id=?"
            );
            ps3.setInt(1, reservationId);
            ResultSet rs3 = ps3.executeQuery();
            String expiry = "";
            if (rs3.next()) {
                expiry = rs3.getString("expiry_date");
            }

            // 8️⃣ Reduce available count
            PreparedStatement update = con.prepareStatement(
                    "UPDATE books SET available=available-1 WHERE book_id=?"
            );
            update.setString(1, bookId);
            update.executeUpdate();

            // 9️⃣ Redirect with success
            response.sendRedirect("Reservebook.jsp?msg=success&expiry=" + expiry);

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

    }
}