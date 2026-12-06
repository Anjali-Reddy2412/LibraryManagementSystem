import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

@WebServlet("/IssueBookServlet")
public class IssueBookServlet extends HttpServlet {
protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String roll = request.getParameter("student_roll");
String book = request.getParameter("book_id");

try{
Connection con = DBConnection.getConnection();

// Update book status
PreparedStatement ps1 = con.prepareStatement("UPDATE books SET `status`='Issued' WHERE book_id=?");
ps1.setString(1, book);
ps1.executeUpdate();

// Insert transaction
PreparedStatement ps2 = con.prepareStatement(
"INSERT INTO transactions(book_id, student_id, issue_date, `status`) VALUES (?, ?, CURDATE(), 'Issued')"
);
ps2.setString(1, book);
ps2.setString(2, roll);
ps2.executeUpdate();

con.close();
response.sendRedirect(request.getContextPath()+"/IssueReturnBooks.jsp?success=Book+Issued");
}catch(Exception e){ e.printStackTrace(); response.getWriter().println(e); }
}
}