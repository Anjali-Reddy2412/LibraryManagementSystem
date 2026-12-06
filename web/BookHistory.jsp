<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

<title>Book History</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>

body{
font-family:Arial;
background-image:url("Images/librarypic2.jpg");
background-size:cover;
}

.header{
    background:#0B3C5D;
    color:white;
    padding:15px 25px;
    display:flex;
    align-items:center;
    justify-content:flex-start; /* Left align content */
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
    z-index:2; /* Ensure above header */
}

.main-box{
width:900px;
margin:60px auto;
background: rgba(255,255,255,0.95);
padding:30px;
border-radius:10px;
box-shadow:0 5px 15px rgba(0,0,0,0.3);
}

.book-img{
width:60px;
height:80px;
object-fit:cover;
}

</style>

</head>

<body>

<div class="header">

    <a href="studentdashboard.jsp" class="btn-back">← Dashboard</a>

    <h3 style="margin:0;">Book History</h3>

</div>


<div class="main-box">

<table class="table table-bordered">

<thead class="table-dark">

<tr>

<th>Image</th>
<th>Title</th>
<th>Author</th>
<th>Reserve Date</th>
<th>Expiry Date</th>
<th>Status</th>

</tr>

</thead>

<tbody>

<%

HttpSession session1 = request.getSession();
String rollno = (String)session1.getAttribute("rollno");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);

PreparedStatement ps = con.prepareStatement(

"SELECT b.book_id,b.title,b.author,r.reserve_date,r.expiry_date,r.status " +
"FROM reserved_books r JOIN books b ON r.book_id=b.book_id WHERE r.roll_no=?"

);

ps.setString(1,rollno);

ResultSet rs = ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>

<img src="BookImageServlet?id=<%=rs.getInt("book_id")%>" class="book-img">

</td>

<td><%=rs.getString("title")%></td>

<td><%=rs.getString("author")%></td>

<td><%=rs.getString("reserve_date")%></td>

<td><%=rs.getString("expiry_date")%></td>

<td>

<%

String status = rs.getString("status");

if(status.equals("Active")){

%>

<span class="badge bg-success">Active</span>

<%
}
else if(status.equals("Expired")){
%>

<span class="badge bg-danger">Expired</span>

<%
}
else{
%>

<span class="badge bg-primary">Collected</span>

<%
}
%>

</td>

</tr>

<%
}

con.close();

}
catch(Exception e){

out.println(e);

}

%>

</tbody>

</table>

</div>

</body>
</html>