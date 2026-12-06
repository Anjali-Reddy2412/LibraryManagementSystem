package com.library;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    response.setContentType("text/html");

    String rollno = request.getParameter("rollno");
    String password = request.getParameter("password");
  try {

   String url = System.getenv("LIBRARY_DB_URL");
String user = System.getenv("LIBRARY_DB_USER");
String password = System.getenv("LIBRARY_DB_PASSWORD");

Connection con = DriverManager.getConnection(url, user, password);

   String query = "SELECT * FROM students_login WHERE rollno=? AND password=?";

   PreparedStatement ps = con.prepareStatement(query);
   ps.setString(1, rollno);
   ps.setString(2, password);

   ResultSet rs = ps.executeQuery();

   if(rs.next()) {

    /* Fetch name from master table */

    String q2 = "SELECT name FROM student_master WHERE rollno=?";
    PreparedStatement ps2 = con.prepareStatement(q2);
    ps2.setString(1, rollno);

    ResultSet rs2 = ps2.executeQuery();

    String name = "";

    if(rs2.next()) {
     name = rs2.getString("name");
    }

    /* Create session */

    HttpSession session = request.getSession();
    session.setAttribute("rollno", rollno);
    session.setAttribute("name", name);

    response.sendRedirect("studentdashboard.jsp");

   } else {

    response.getWriter().println(
      "<script>alert('Invalid Roll Number or Password');window.location='studentlogin.jsp';</script>"
    );

   }

   con.close();

  } catch(Exception e){

    e.printStackTrace();

    response.getWriter().println("<h2>Login Error</h2>");
    response.getWriter().println(e);

}

 }

}