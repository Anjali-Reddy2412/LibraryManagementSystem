import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/AddBookServlet")
@MultipartConfig(maxFileSize = 16177215)

public class AddBookServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String category = request.getParameter("category");
        int available = Integer.parseInt(request.getParameter("available"));

        Part filePart = request.getPart("image");
        InputStream inputStream = null;

        if (filePart != null) {
            inputStream = filePart.getInputStream();
        }

        try {

            Connection con = DBConnection.getConnection();

            String query = "INSERT INTO books(title,author,category,available,image) VALUES(?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, title);
            ps.setString(2, author);
            ps.setString(3, category);
            ps.setInt(4, available);

            if (inputStream != null) {
                ps.setBlob(5, inputStream);
            }

            int row = ps.executeUpdate();

            if (row > 0) {
                response.sendRedirect("ManageBooks.jsp");
            } else {
                response.getWriter().println("Error adding book");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}