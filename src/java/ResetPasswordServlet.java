import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        HttpSession session = request.getSession();
        String rollno = (String) session.getAttribute("resetRollno");

        if (rollno == null) {
            response.sendRedirect("studentlogin.jsp");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            response.sendRedirect("ResetPassword.jsp?error=PasswordMismatch");
            return;
        }

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "UPDATE students_login SET password=? WHERE rollno=?");

            ps.setString(1, newPassword);
            ps.setString(2, rollno);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("studentlogin.jsp?msg=PasswordUpdated");
            } else {
                response.getWriter().println("Password update failed.");
            }

            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");
            response.getWriter().println("<h3>Error occurred</h3>");
            response.getWriter().println("<p>" + e.getMessage() + "</p>");
        }
    }
}