<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>

<%
String rollno = (String)session.getAttribute("rollno");

if(rollno == null){
    response.sendRedirect("studentlogin.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Contributions - Smart Library</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <style>
        body{
            font-family: Arial;
            margin:0;
            background-image: url("Images/librarypic2.jpg");
            background-size: cover;
            background-position: center;
        }

        /* HEADER */
        .header{
    background:#0B3C5D;
    color:white;
    padding:15px 25px;
    display:flex;
    align-items:center;
    justify-content:flex-start; /* Align content to start (left) */
    position:relative;
    border-bottom:5px solid #D4AF37;
}

.header h3{
    position:absolute;
    left:50%;
    transform:translateX(-50%);
    margin:0;
}

.btn-back{
    background:white;
    color:#0B3C5D;
    border:none;
    padding:6px 12px;
    border-radius:5px;
    font-weight:bold;
    text-decoration:none;
    z-index:2; /* Ensure it stays above header background */
}

        /* MAIN BOX */
        .main-box{
            width:95%;
            max-width:1000px;
            margin:60px auto;
            background:rgba(255,255,255,0.95);
            padding:35px;
            border-radius:10px;
            box-shadow:0 5px 15px rgba(0,0,0,0.3);
        }

        .main-box h2{
            text-align:center;
            color:#0B3C5D;
            margin-bottom:25px;
            font-weight:bold;
        }

        .contributions-table img{
            width:80px;
            height:100px;
            object-fit:cover;
            border-radius:5px;
        }

        .footer{
            background:#0B3C5D;
            color:white;
            text-align:center;
            padding:15px;
            border-top:5px solid #D4AF37;
            margin-top:40px;
        }
    </style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <h3>My Contributions</h3>
    <a href="studentdashboard.jsp" class="btn-back">← Dashboard</a>
</div>

<!-- MAIN CONTENT -->
<div class="main-box">
    <h2>Books You Contributed</h2>

    <%
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);

            PreparedStatement ps = con.prepareStatement(
                    "SELECT c.contribution_id, c.date, b.book_id, b.title, b.author, b.category, b.image " +
                    "FROM contributions c JOIN books b ON c.book_id = b.book_id " +
                    "WHERE c.rollno = ? " +
                    "ORDER BY c.date DESC"
            );

            ps.setString(1, rollno);
            ResultSet rs = ps.executeQuery();
    %>

    <table class="table table-bordered table-hover contributions-table">
        <thead class="table-dark">
            <tr>
                <th>Book Image</th>
                <th>Book Title</th>
                <th>Author</th>
                <th>Category</th>
                <th>Contribution Date</th>
            </tr>
        </thead>
        <tbody>
            <%
                boolean found = false;
                while(rs.next()){
                    found = true;
                    String imagePath = rs.getString("image"); // Path of image in books table
            %>
            <tr>
                <td><img src="<%=imagePath%>" alt="Book Image"></td>
                <td><%=rs.getString("title")%></td>
                <td><%=rs.getString("author")%></td>
                <td><%=rs.getString("category")%></td>
                <td><%=rs.getDate("date")%></td>
            </tr>
            <%
                }
                if(!found){
            %>
            <tr>
                <td colspan="5" style="text-align:center;font-weight:bold;">
                    You have not contributed any books yet.
                </td>
            </tr>
            <%
                }
                rs.close();
                ps.close();
                con.close();
            }catch(Exception e){
                out.println(e);
            }
            %>
        </tbody>
    </table>
</div>

<!-- FOOTER -->
<div class="footer">
    <p>© 2026 Kakatiya University College of Engineering and Technology</p>
    <p>Smart Library Management System</p>
</div>

</body>
</html>