

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/UploadBooksServlet")
@MultipartConfig
public class UploadBooksServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String sql = "INSERT INTO books "
                + "(title, author, category, total, available, image) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try {
            Part filePart = request.getPart("excelFile");

            if (filePart == null || filePart.getSize() == 0) {
                response.getWriter().println("Please select a CSV file.");
                return;
            }

            try (
                BufferedReader reader = new BufferedReader(
                    new InputStreamReader(
                        filePart.getInputStream(), StandardCharsets.UTF_8
                    )
                );
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)
            ) {

                if (con == null) {
                    throw new Exception("Database connection failed.");
                }

                String line;
                int rowNumber = 0;

                con.setAutoCommit(false);

                while ((line = reader.readLine()) != null) {

                    rowNumber++;

                    // Skip header row
                    if (rowNumber == 1) {
                        continue;
                    }

                    if (line.trim().isEmpty()) {
                        continue;
                    }

                    String[] data = line.split(",", -1);

                    if (data.length < 4) {
                        throw new Exception(
                            "Invalid CSV data at row " + rowNumber
                        );
                    }

                    String title = data[0].trim();
                    String author = data[1].trim();
                    String category = data[2].trim();
                    int total = Integer.parseInt(data[3].trim());

                    if (title.isEmpty() || author.isEmpty()
                            || category.isEmpty() || total < 0) {
                        throw new Exception(
                            "Invalid book details at row " + rowNumber
                        );
                    }

                    ps.setString(1, title);
                    ps.setString(2, author);
                    ps.setString(3, category);
                    ps.setInt(4, total);
                    ps.setInt(5, total);
                    ps.setString(6, "default-book.png");

                    ps.addBatch();
                }

                ps.executeBatch();
                con.commit();
                con.setAutoCommit(true);
            }

            response.sendRedirect("ManageBooks.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/plain");
            response.getWriter().println(
                "Upload failed: " + e.getMessage()
            );
        }
    }
}