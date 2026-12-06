import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ForgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String rollno = request.getParameter("rollno");
        String email = request.getParameter("email");

        if (rollno == null || rollno.isEmpty() || email == null || email.isEmpty()) {
            response.sendRedirect("forgotpassword.jsp?error=EmptyFields");
            return;
        }

        Connection con = null;

        try {

            // Load MySQL Driver
            con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM students_login WHERE rollno=? AND email=?");

            ps.setString(1, rollno);
            ps.setString(2, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                HttpSession session = request.getSession();
                session.setAttribute("resetRollno", rollno);

                response.sendRedirect("ResetPassword.jsp");

            } else {

                response.sendRedirect("forgotpassword.jsp?error=InvalidDetails");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                    "<h3>Server Error Occurred</h3>" +
                    "<p>" + e.getMessage() + "</p>"
            );
        }
    }
}