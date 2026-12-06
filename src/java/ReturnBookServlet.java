import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.sql.*;

@WebServlet("/ReturnBookServlet")
public class ReturnBookServlet extends HttpServlet {
protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String roll = request.getParameter("student_roll");
String book = request.getParameter("book_id");

try{
Connection con = DBConnection.getConnection();

// Update book status
PreparedStatement ps1 = con.prepareStatement("UPDATE books SET `status`='Available' WHERE book_id=?");
ps1.setString(1, book);
ps1.executeUpdate();

// Update transaction
PreparedStatement ps2 = con.prepareStatement(
"UPDATE transactions SET return_date=CURDATE(), `status`='Returned' WHERE book_id=? AND student_id=? AND `status`='Issued'"
);
ps2.setString(1, book);
ps2.setString(2, roll);
ps2.executeUpdate();

con.close();
response.sendRedirect(request.getContextPath()+"/IssueReturnBooks.jsp?success=Book+Returned");
}catch(Exception e){ e.printStackTrace(); response.getWriter().println(e); }
}
}