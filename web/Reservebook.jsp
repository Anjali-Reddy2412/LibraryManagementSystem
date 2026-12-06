<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

<title>Search Books - Smart Library</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<style>

body{
font-family:Arial;
margin:0;
background-image:url("Images/librarypic2.jpg");
background-size:cover;
background-position:center;
}

/* HEADER */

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

/* MAIN BOX */

.main-box{
width:1000px;
max-width:95%;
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
}

/* SEARCH */

.search-box{
display:flex;
gap:10px;
margin-bottom:25px;
}

/* BOOK CARDS */

.book-container{
display:flex;
flex-wrap:wrap;
gap:25px;
justify-content:center;
}

.book-card{
width:220px;
background:white;
border-radius:10px;
box-shadow:0 4px 12px rgba(0,0,0,0.2);
padding:15px;
text-align:center;
}

.book-card img{
width:120px;
height:160px;
object-fit:cover;
border-radius:6px;
margin-bottom:10px;
}

.book-title{
font-weight:bold;
font-size:18px;
color:#0B3C5D;
}

.book-author{
font-size:14px;
color:#555;
margin-bottom:5px;
}

.book-category{
font-size:13px;
color:#777;
margin-bottom:5px;
}

.book-available{
font-weight:bold;
margin-bottom:10px;
}

/* BUTTON */

.reserve-btn{
background:#0B3C5D;
color:white;
border:none;
padding:6px 12px;
border-radius:5px;
font-weight:bold;
}

.reserve-btn:hover{
background:#07273D;
}

/* FOOTER */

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

<h3 style="margin:0;">Search Books</h3>

<a href="studentdashboard.jsp" class="btn btn-light">
← Dashboard
</a>

</div>


<!-- MAIN CONTENT -->

<div class="main-box">

<h2>Search Library Books</h2>

<form method="get">

<div class="search-box">

<input type="text"
name="keyword"
class="form-control"
placeholder="Enter book title or author"
required>

<button class="btn btn-primary">
Search
</button>

</div>

</form>


<%

String keyword = request.getParameter("keyword");

if(keyword != null){

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);

PreparedStatement ps = con.prepareStatement(
"SELECT * FROM books WHERE title LIKE ? OR author LIKE ?"
);

ps.setString(1,"%"+keyword+"%");
ps.setString(2,"%"+keyword+"%");

ResultSet rs = ps.executeQuery();

%>

<div class="book-container">

<%

boolean found = false;

while(rs.next()){

found = true;

%>

<div class="book-card">

<img src="BookImageServlet?id=<%=rs.getInt("book_id")%>">

<div class="book-title">
<%=rs.getString("title")%>
</div>

<div class="book-author">
<%=rs.getString("author")%>
</div>

<div class="book-category">
Category: <%=rs.getString("category")%>
</div>

<div class="book-available">
Available: <%=rs.getInt("available")%>
</div>

<form action="ReserveBookServlet" method="post">

<input type="hidden"
name="bookId"
value="<%=rs.getInt("book_id")%>">

<button class="reserve-btn">
Reserve
</button>

</form>

</div>

<%
}

if(!found){
%>

<p style="font-weight:bold;text-align:center;">
No books found
</p>

<%
}

%>

</div>

<%

con.close();

}
catch(Exception e){
out.println(e);
}

}
else{
%>

<p style="text-align:center;font-weight:bold;color:#555;">
Search for a book to see results
</p>

<%
}

%>

</div>
<!-- SUCCESS DIALOG -->

<div class="modal fade" id="successModal">
<div class="modal-dialog">
<div class="modal-content">

<div class="modal-header bg-success text-white">
<h5 class="modal-title">Reservation Successful</h5>
</div>

<div class="modal-body">
Reservation successful.<br>
Please collect your book before:<br>
<b id="expiryTime"></b>
</div>

<div class="modal-footer">
<button class="btn btn-success" data-bs-dismiss="modal">OK</button>
</div>

</div>
</div>
</div>



<!-- MAX BOOK LIMIT -->

<div class="modal fade" id="maxBooksModal">
<div class="modal-dialog">
<div class="modal-content">

<div class="modal-header bg-danger text-white">
<h5 class="modal-title">Limit Reached</h5>
</div>

<div class="modal-body">
You cannot reserve more than 3 books.
</div>

<div class="modal-footer">
<button class="btn btn-danger" data-bs-dismiss="modal">OK</button>
</div>

</div>
</div>
</div>



<!-- SAME TITLE -->

<div class="modal fade" id="sameTitleModal">
<div class="modal-dialog">
<div class="modal-content">

<div class="modal-header bg-warning">
<h5 class="modal-title">Book Already Reserved</h5>
</div>

<div class="modal-body">
You already reserved this book title.
</div>

<div class="modal-footer">
<button class="btn btn-warning" data-bs-dismiss="modal">OK</button>
</div>

</div>
</div>
</div>



<!-- BOOK NOT AVAILABLE -->

<div class="modal fade" id="notAvailableModal">
<div class="modal-dialog">
<div class="modal-content">

<div class="modal-header bg-danger text-white">
<h5 class="modal-title">Book Not Available</h5>
</div>

<div class="modal-body">
This book is currently not available.
</div>

<div class="modal-footer">
<button class="btn btn-danger" data-bs-dismiss="modal">OK</button>
</div>

</div>
</div>
</div>
<script>

const params = new URLSearchParams(window.location.search);
let msg = params.get("msg");

if(msg === "success"){
let expiry = params.get("expiry");
document.getElementById("expiryTime").innerText = expiry;
new bootstrap.Modal(document.getElementById("successModal")).show();
}

if(msg === "maxbooks"){
new bootstrap.Modal(document.getElementById("maxBooksModal")).show();
}

if(msg === "sametitle"){
new bootstrap.Modal(document.getElementById("sameTitleModal")).show();
}

if(msg === "notavailable"){
new bootstrap.Modal(document.getElementById("notAvailableModal")).show();
}

</script>
<!-- FOOTER -->

<div class="footer">

<p>
© 2026 Kakatiya University College of Engineering and Technology
</p>

<p>
Smart Library Management System
</p>

</div>

</body>
</html>