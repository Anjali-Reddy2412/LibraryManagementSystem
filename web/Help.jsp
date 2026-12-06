<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Help - Smart Library Management System</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>

body{
    font-family:Arial;
    margin:0;
    background-image: url("Images/librarypic2.jpg"); /* same background as login page */
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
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
    background:white;
    color:#0B3C5D;
    border:none;
    padding:8px 15px;
    border-radius:5px;
    font-weight:bold;
    cursor:pointer;
}

.logo-container{
    background:white;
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
    color:#444;
}

/* HELP CONTENT */

.help-box{
    width:700px; /* reduced width */
    max-width:95%; /* responsive */
    margin:60px auto;
    background: rgba(255,255,255,0.95); /* slightly transparent */
    padding:35px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
    border:2px solid #0B3C5D;
}

.help-box h2{
    text-align:center;
    color:#0B3C5D;
    margin-bottom:30px;
}

.section-title{
    color:#0B3C5D;
    margin-top:25px;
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

@media (max-width: 768px){
    .help-box{
        padding:25px;
    }
    .logo-container{
        flex-direction: column;
    }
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

<!-- HELP CONTENT -->
<div class="help-box">

    <h2>Help & User Guide</h2>

    <!-- STUDENT GUIDE -->
    <h4 class="section-title">Student Guide</h4>
    <ol>
        <li>Go to the <b>Student Login</b> page.</li>
        <li>If you are a new user, click <b>Register</b> and create your account using your Roll Number and Email.</li>
        <li>Enter your <b>Roll Number and Password</b> to login.</li>
        <li>Use the system to <b>search books</b> available in the library.</li>
        <li>If you forget your password, click <b>Forgot Password</b> and reset it using your email verification.</li>
    </ol>

    <!-- LIBRARIAN GUIDE -->
    <h4 class="section-title">Librarian Guide</h4>
    <ol>
        <li>Login using the <b>Librarian Login</b> page.</li>
        <li>After login, you can manage the library system.</li>
        <li>Functions available for librarian include:</li>
        <ul>
            <li>Add new books to the library</li>
            <li>View available books</li>
            <li>Issue books to students</li>
            <li>Accept returned books</li>
            <li>Manage student records</li>
        </ul>
    </ol>

    <!-- FAQ -->
    <h4 class="section-title">Frequently Asked Questions</h4>
    <p><b>Q1: I forgot my password. What should I do?</b></p>
    <p>Use the <b>Forgot Password</b> option on the login page and reset your password using your registered email.</p>

    <p><b>Q2: My roll number is not accepted during registration.</b></p>
    <p>Make sure your roll number exists in the library database. If the issue continues, contact the librarian.</p>

    <p><b>Q3: I cannot login even with correct details.</b></p>
    <p>Please check your roll number and password carefully or contact the library administrator.</p>

    <!-- CONTACT -->
    <h4 class="section-title">Need More Help?</h4>
    <p>If you face any technical issues, please contact the library office.</p>
    <p>
        📧 Email: library@kucet.ac.in <br>
        📞 Phone: +91-XXXXXXXXXX <br>
        📍 Library Office, KUCET Campus
    </p>

</div>

<!-- FOOTER -->
<div class="footer">
    <p>© 2026 Kakatiya University College of Engineering and Technology</p>
    <p>Smart Library Management System</p>
</div>

</body>
</html>