<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%
String username = (String) session.getAttribute("username");

if (username == null) {
    response.sendRedirect("librarianlogin.jsp");
}
%>
<!DOCTYPE html>
<html>
<head>
<title>Librarian Dashboard - Smart Library</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<style>
body{font-family:Arial; margin:0; background:#F4F6F9;}
.header{background:#0B3C5D; padding:18px 25px; display:flex; align-items:center; justify-content:space-between; border-bottom:5px solid #D4AF37; color:white;}
.dashboard-title{text-align:center; flex:1;}
.dashboard-title h1{margin:0; font-size:30px; font-weight:700; letter-spacing:1px;}
.dashboard-title h2{margin:3px 0 0 0; font-size:22px; font-weight:500; letter-spacing:0.5px;}
.dashboard-area{background-image: url("Images/librarianpic3.jpg"); background-size: cover; background-position: center; padding:60px 0;}
.welcome-box{background: rgba(255,255,255,0.95); padding: 15px 25px; border-radius: 8px; display: inline-block; margin-bottom: 30px; border:2px solid #0B3C5D; color: #0B3C5D; font-weight:bold; text-align:center;}
.dashboard-card{height:200px; border:2px solid #0B3C5D; border-radius:8px; padding:20px; background: rgba(255,255,255,0.95); display:flex; flex-direction:column; justify-content:space-between; transition:0.3s;}
.dashboard-card:hover{transform:scale(1.05); box-shadow:0 6px 18px rgba(0,0,0,0.3);}
.dashboard-card h5{color:#0B3C5D; font-weight:bold;}
.dashboard-card p{font-size:14px;}
.footer{background:#0B3C5D; color:white; text-align:center; padding:15px; border-top:5px solid #D4AF37; font-size:14px;}
.dashboard-container{display:flex; flex-direction:column; align-items:center;}
</style>
</head>
<body>

<!-- HEADER -->
<!-- HEADER -->
<div class="header">

    <div class="dashboard-title">
        <h1>KUCET LIBRARY MANAGEMENT SYSTEM</h1>
        <h2>Librarian Dashboard</h2>
    </div>

    <!-- Logout Button -->
    <a href="LibrarianLogoutServlet">
        <button style="
            background:white;
            color:#0B3C5D;
            border:none;
            padding:8px 15px;
            border-radius:5px;
            font-weight:bold;
            cursor:pointer;
        ">
            🚪 Logout
        </button>
    </a>

</div>

<!-- DASHBOARD AREA -->
<div class="dashboard-area">
    <div class="container dashboard-container">
        <div class="welcome-box">
    Welcome <b><%=username%></b>
</div>
        <div class="row g-4">

            <!-- Manage Books -->
            <div class="col-lg-3 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <h5>📚 Manage Books</h5>
                    <p>Add, update, or delete books in the library</p>
                    <a href="ManageBooks.jsp" class="btn btn-primary">Open</a>
                </div>
            </div>

            <!-- Manage Students -->
            <div class="col-lg-3 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <h5>👨‍🎓 Manage Students</h5>
                    <p>Approve or manage student registrations</p>
                    <a href="ManageStudents.jsp" class="btn btn-primary">Open</a>
                </div>
            </div>

            <!-- Issue / Return Books -->
            <div class="col-lg-3 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <h5>📌 Issue / Return Books</h5>
                    <p>Handle issuing and returning books</p>
                    <a href="IssueReturnBook.jsp" class="btn btn-primary">Open</a>
                </div>
            </div>

            <!-- Fines Management -->
            <div class="col-lg-3 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <h5>💰 Fines Management</h5>
                    <p>Track fines for late book returns</p>
                    <a href="FinesManagement.jsp" class="btn btn-primary">Open</a>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- FOOTER -->
<div class="footer">
    <p>© 2026 Kakatiya University College of Engineering and Technology</p>
    <p>Smart Library Management System</p>
</div>

</body>
</html>