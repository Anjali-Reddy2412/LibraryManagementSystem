<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<%
String rollno = (String)session.getAttribute("resetRollno");
if(rollno == null){
    response.sendRedirect("studentlogin.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Reset Password - Smart Library</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>

body{
    font-family:Arial;
    background:#F4F6F9;
    margin:0;
}

/* HEADER */
.header{
    background:#0B3C5D;
    padding:15px 25px;
    display:flex;
    align-items:center;
    justify-content:space-between;
    border-bottom:5px solid #D4AF37;
}

.home-btn{
    background:rgba(255,255,255,0.95);
    color:#0B3C5D;
    border:none;
    padding:8px 15px;
    border-radius:5px;
    font-weight:bold;
    cursor:pointer;
}

.home-btn:hover{
    background:#f1c40f;
}

/* LOGO SECTION */
.logo-container{
    background:rgba(255,255,255,0.95);
    padding:12px 30px;
    border-radius:6px;
    display:flex;
    align-items:center;
    gap:15px;
    margin:auto;
}

.logo-container img{
    height:55px;
}

.logo-text{
    line-height:1.3;
    text-align:center;
}

.logo-text h1{
    margin:0;
    font-size:22px;
    font-weight:bold;
    color:#0B3C5D;
}

.logo-text h2{
    margin:0;
    font-size:18px;
    font-weight:bold;
    color:#0B3C5D;
}

.logo-text p{
    margin:0;
    font-size:14px;
}

/* BACKGROUND SECTION */
.background-section{
    background-image:url("Images/librarypic2.jpg");
    background-size:cover;
    background-position:center;
    padding:60px 0;
    min-height:calc(100vh - 70px);
    display:flex;
    justify-content:center;
    align-items:flex-start;
    position:relative;
}

/* RESET CARD */
.reset-container{
    width:100%;
    max-width:420px;
    margin-top:50px; /* move card slightly higher */
}

.reset-card{
    background:rgba(255,255,255,0.95);
    border-radius:10px;
    padding:30px;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
    border:2px solid #0B3C5D;
}

.reset-card h3{
    text-align:center;
    color:#0B3C5D;
    margin-bottom:25px;
}

/* TEXT FIELD STYLE */
.form-control{
    border:2px solid #0B3C5D;
    transition:0.3s;
    background:white; /* same as registration page */
    color:#0B3C5D;
}

.form-control:hover{
    border-color:#D4AF37;
}

.form-control:focus{
    border-color:#0B3C5D;
    box-shadow:0 0 5px rgba(11,60,93,0.4);
    outline:none;
}

/* BUTTON */
.reset-btn{
    background:#0B3C5D;
    color:white;
    border:none;
    width:100%;
    padding:10px;
    border-radius:5px;
    font-weight:bold;
}

.reset-btn:hover{
    background:#07273D;
}

/* FOOTER */
.footer{
    background:#0B3C5D;
    color:white;
    text-align:center;
    padding:15px;
    border-top:5px solid #D4AF37;
    font-size:14px;
    position:relative;
    margin-top:0;
}

</style>

</head>
<body>

<!-- HEADER -->
<div class="header">
    <a href="index.jsp">
        <button class="home-btn">← Home</button>
    </a>

    <div class="logo-container">
        <img src="Images/kucet 2 logo.jpg">
        <div class="logo-text">
            <h1>KAKATIYA UNIVERSITY</h1>
            <h2>COLLEGE OF ENGINEERING AND TECHNOLOGY</h2>
            <p>Warangal - 506009, Telangana</p>
        </div>
    </div>

    <div style="width:80px;"></div>
</div>

<!-- BACKGROUND SECTION -->
<div class="background-section">
    <div class="reset-container">
        <div class="reset-card">
            <h3>Reset Password</h3>
            <form action="ResetPasswordServlet" method="post">

                <div class="mb-3">
                    <label>New Password</label>
                    <input type="password" name="newPassword" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label>Confirm Password</label>
                    <input type="password" name="confirmPassword" class="form-control" required>
                </div>

                <button type="submit" class="reset-btn">Update Password</button>
            </form>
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