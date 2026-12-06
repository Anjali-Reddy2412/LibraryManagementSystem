import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BookImageServlet")
public class BookImageServlet extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String id = request.getParameter("id");

try{

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
"SELECT image FROM books WHERE book_id=?"
);

ps.setString(1,id);

ResultSet rs = ps.executeQuery();

if(rs.next()){

byte[] img = rs.getBytes("image");

response.setContentType("image/jpeg"); // or image/png or image/webp

OutputStream os = response.getOutputStream();

os.write(img);

os.flush();
os.close();

}

con.close();

}
catch(Exception e){
e.printStackTrace();
}

}
}