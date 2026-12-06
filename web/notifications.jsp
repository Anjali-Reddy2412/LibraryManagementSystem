<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*"%>

<%
String rollno = (String) session.getAttribute("rollno");
if (rollno == null) {
    response.sendRedirect("studentlogin.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Notifications - Smart Library</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
body{
    font-family: Arial;
    background-image: url("Images/librarypic2.jpg");
    background-size: cover;
    background-position: center;
    margin:0;
}

.header{
    background:#0B3C5D;
    color:white;
    padding:15px 25px;
    display:flex;
    justify-content:center;
    align-items:center;
    position:relative;
    border-bottom:5px solid #D4AF37;
}

.header a{
    position:absolute;
    left:20px;
}

.main-box{
    width:900px;
    margin:60px auto;
    background: rgba(255,255,255,0.95);
    padding:30px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
}

.footer{
    background:#0B3C5D;
    color:white;
    text-align:center;
    padding:15px;
    border-top:5px solid #D4AF37;
    margin-top:40px;
}
.unread{
    font-weight:bold;
}
</style>
</head>
<body>

<div class="header">
<h3>Notifications</h3>
<a href="studentdashboard.jsp" class="btn btn-light">← Dashboard</a>
</div>

<div class="main-box">

<%
try {
   Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM notifications WHERE rollno=? ORDER BY date DESC"
    );
    ps.setString(1, rollno);
    ResultSet rs = ps.executeQuery();

%>

<table class="table table-bordered table-hover">
<thead class="table-dark">
<tr>
<th>Title</th>
<th>Message</th>
<th>Date</th>
<th>Status</th>
</tr>
</thead>
<tbody>
<%
boolean hasNotif = false;
while(rs.next()){
    hasNotif = true;
    String title = rs.getString("title");
    String message = rs.getString("message");
    Timestamp date = rs.getTimestamp("date");
    String status = rs.getString("status");
%>
<tr class="<%= status.equals("Unread") ? "unread" : "" %>">
<td><%= title %></td>
<td><%= message %></td>
<td><%= date %></td>
<td><%= status %></td>
</tr>
<%
}
if(!hasNotif){
%>
<tr>
<td colspan="4" style="text-align:center;">No notifications yet</td>
</tr>
<%
}
rs.close();
ps.close();
con.close();
} catch(Exception e){
    out.println(e);
}
%>
</tbody>
</table>

</div>

<div class="footer">
<p>© 2026 Kakatiya University College of Engineering and Technology</p>
<p>Smart Library Management System</p>
</div>

</body>
</html>