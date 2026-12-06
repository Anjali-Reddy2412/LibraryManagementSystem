package com.library;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StudentRegisterServlet")
public class StudentRegisterServlet extends HttpServlet {

 protected void doPost(HttpServletRequest request, HttpServletResponse response)
         throws ServletException, IOException {

  response.setContentType("text/html");

  String rollno = request.getParameter("rollno");
  String email = request.getParameter("email");
  String password = request.getParameter("password");

  try {

   String url = System.getenv("LIBRARY_DB_URL");
String user = System.getenv("LIBRARY_DB_USER");
String dbPassword = System.getenv("LIBRARY_DB_PASSWORD");

Connection con = DriverManager.getConnection(url, user, dbPassword);

   /* CHECK ROLLNO IN MASTER TABLE */

   String q1 = "SELECT * FROM student_master WHERE rollno=?";
   PreparedStatement ps1 = con.prepareStatement(q1);
   ps1.setString(1, rollno);

   ResultSet rs = ps1.executeQuery();

   if(rs.next()) {

    /* CHECK IF STUDENT ALREADY REGISTERED */

    String q2 = "SELECT * FROM students_login WHERE rollno=?";
    PreparedStatement ps2 = con.prepareStatement(q2);
    ps2.setString(1, rollno);

    ResultSet rs2 = ps2.executeQuery();

    if(rs2.next()) {

     response.getWriter().println(
      "<script>alert('Student Already Registered');window.location='studentregistration.jsp';</script>"
     );

    }
    else {

     /* INSERT NEW STUDENT */

     String q3 = "INSERT INTO students_login(rollno,email,password,verified) VALUES(?,?,?,0)";
     PreparedStatement ps3 = con.prepareStatement(q3);

     ps3.setString(1, rollno);
     ps3.setString(2, email);
     ps3.setString(3, password);

     int i = ps3.executeUpdate();

     if(i>0) {

      response.getWriter().println(
       "<script>alert('Registration Successful');window.location='studentlogin.jsp';</script>"
      );

     }
     else {

      response.getWriter().println(
       "<script>alert('Registration Failed');window.location='studentregistration.jsp';</script>"
      );

     }

    }

   }
   else {

    response.getWriter().println(
     "<script>alert('Roll Number Not Found In College Records');window.location='studentregistration.jsp';</script>"
    );

   }

   con.close();

  }
  catch(Exception e){

    e.printStackTrace();

    response.getWriter().println("<h2>Actual Error:</h2>");
    response.getWriter().println(e.toString());

}

  }

 }

