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

@WebServlet("/UpdateBookServlet")
public class UpdateBookServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

try{

int id = Integer.parseInt(request.getParameter("id"));
String title = request.getParameter("title");
String author = request.getParameter("author");
String category = request.getParameter("category");
int total = Integer.parseInt(request.getParameter("total"));

Connection con = DBConnection.getConnection();

/* Get current book data */

PreparedStatement ps1 = con.prepareStatement(
"select total,available from books where book_id=?");

ps1.setInt(1,id);

ResultSet rs = ps1.executeQuery();

int oldTotal = 0;
int available = 0;

if(rs.next()){

oldTotal = rs.getInt("total");
available = rs.getInt("available");

}

/* calculate issued books */

int issued = oldTotal - available;

/* SAFETY CHECK */

if(total < issued){

response.getWriter().println(
"<script>alert('Total books cannot be less than issued books!');window.location='ManageBooks.jsp';</script>");

return;

}

/* recalculate available */

available = total - issued;

/* update book */

PreparedStatement ps2 = con.prepareStatement(
"update books set title=?,author=?,category=?,total=?,available=? where book_id=?");

ps2.setString(1,title);
ps2.setString(2,author);
ps2.setString(3,category);
ps2.setInt(4,total);
ps2.setInt(5,available);
ps2.setInt(6,id);

ps2.executeUpdate();

response.sendRedirect("ManageBooks.jsp");

}catch(Exception e){
e.printStackTrace();
}

}

}