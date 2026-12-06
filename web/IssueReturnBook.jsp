<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Issue / Return Books</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<script src="https://unpkg.com/html5-qrcode"></script>

<style>
body{font-family:Arial;margin:0;}
.header{background:#0B3C5D;padding:18px 25px;display:flex;align-items:center;border-bottom:5px solid #D4AF37;color:white;}
.dashboard-title{flex:1;text-align:center;margin-right:80px;}
.dashboard-area{background-image:url("Images/librarianpic3.jpg");background-size:cover;background-position:center;min-height:90vh;padding:40px 0;}
.content-box{background:rgba(255,255,255,0.95);padding:30px;border-radius:10px;border:2px solid #0B3C5D;text-align:center;}
.section{display:none;margin-top:30px;}
</style>
</head>

<body>

<div class="header">
    <div><a href="LibrarianDashboard.jsp"><button class="btn btn-light">Dashboard</button></a></div>
    <div class="dashboard-title"><h2>KUCET LIBRARY MANAGEMENT SYSTEM</h2></div>
</div>

<div class="dashboard-area">
<div class="container">
<div class="content-box">

<h3>Select Action</h3>
<button class="btn btn-success m-2" onclick="showIssue()">Issue Book</button>
<button class="btn btn-primary m-2" onclick="showReturn()">Return Book</button>

<!-- ISSUE SECTION -->
<div id="issueSection" class="section">
<h4>Scan Student QR then Book QR</h4>
<div id="reader" style="width:350px;margin:auto;"></div>

<form action="<%=request.getContextPath()%>/IssueBookServlet" method="post">
<div class="row mt-3">
<div class="col-md-4"><input type="text" name="student_roll" class="form-control" placeholder="Student Roll No" required></div>
<div class="col-md-4"><input type="text" id="book_id" name="book_id" class="form-control" placeholder="Book ID" required></div>
<div class="col-md-4"><button class="btn btn-success w-100">Issue Book</button></div>
</div>
</form>
</div>

<!-- RETURN SECTION -->
<div id="returnSection" class="section">
<h4>Return Book</h4>
<form action="<%=request.getContextPath()%>/ReturnBookServlet" method="post">
<div class="row mt-3">
<div class="col-md-4"><input type="text" name="student_roll" class="form-control" placeholder="Student Roll No" required></div>
<div class="col-md-4"><input type="text" name="book_id" class="form-control" placeholder="Book ID" required></div>
<div class="col-md-4"><button class="btn btn-primary w-100">Return Book</button></div>
</div>
</form>
</div>

<!-- HISTORY SECTION -->
<hr>
<h4 class="mt-4">📊 Book Issue / Return History</h4>
<div class="table-responsive mt-3">
<table class="table table-bordered table-striped">
<thead class="table-dark">
<tr>
<th>ID</th>
<th>Student Roll</th>
<th>Book ID</th>
<th>Issue Date</th>
<th>Return Date</th>
<th>Status</th>
</tr>
</thead>
<tbody>
<%
try{
Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);
PreparedStatement ps = con.prepareStatement(
    "SELECT id, student_id, book_id, issue_date, return_date, `status` FROM transactions ORDER BY id DESC"
);
ResultSet rs = ps.executeQuery();
while(rs.next()){
%>
<tr>
<td><%=rs.getInt("id")%></td>
<td><%=rs.getString("student_id")%></td>
<td><%=rs.getString("book_id")%></td>
<td><%=rs.getDate("issue_date")%></td>
<td><%=rs.getDate("return_date")%></td>
<td>
<% if("Issued".equals(rs.getString("status"))){ %>
<span class="badge bg-danger">Issued</span>
<% } else { %>
<span class="badge bg-success">Returned</span>
<% } %>
</td>
</tr>
<%
}
con.close();
}catch(Exception e){ out.println(e); }
%>
</tbody>
</table>
</div>

</div>
</div>
</div>

<script>
var scanner;
var scanCount = 0;

function showIssue(){
document.getElementById("issueSection").style.display="block";
document.getElementById("returnSection").style.display="none";
scanCount = 0;
if(scanner){ scanner.clear(); }
scanner = new Html5QrcodeScanner("reader",{fps:10,qrbox:250});
scanner.render(onScanSuccess);
}

function showReturn(){
document.getElementById("returnSection").style.display="block";
document.getElementById("issueSection").style.display="none";
}

function onScanSuccess(decodedText){
if(scanCount == 0){
document.getElementsByName("student_roll")[0].value = decodedText;
alert("Student Scanned: " + decodedText);
scanCount++;
} else if(scanCount == 1){
document.getElementById("book_id").value = decodedText;
alert("Book Scanned: " + decodedText);
scanCount++;
if(scanner){ scanner.clear(); }
}
}
</script>

</body>
</html>