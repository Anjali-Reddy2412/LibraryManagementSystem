<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>About - Smart Library Management System</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>

body{
    font-family:Arial;
    margin:0;
    background-image: url("Images/librarypic2.jpg"); /* same as student login */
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

/* ABOUT CONTENT */

.about-box{
    width:900px;
    margin:60px auto;
    background: rgba(255,255,255,0.95); /* slightly transparent */
    padding:40px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
    border:2px solid #0B3C5D;
}

.about-box h2{
    text-align:center;
    color:#0B3C5D;
    margin-bottom:25px;
}

.about-box p{
    font-size:16px;
    line-height:1.7;
}

.features{
    margin-top:20px;
}

.features h4{
    color:#0B3C5D;
}

.features ul{
    padding-left:20px;
}

.features li{
    margin-bottom:8px;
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

<!-- ABOUT CONTENT -->
<div class="about-box">

    <h2>About Smart Library Management System</h2>

    <p>
    The Smart Library Management System is a web-based application designed to simplify and automate the management of library activities in educational institutions.
    This system helps librarians and students efficiently manage book records, issue and return books, and maintain student information.
    </p>

    <p>
    The system reduces manual work and improves accuracy in managing library operations. It provides a user-friendly interface where students can access library services and librarians can manage books easily.
    </p>

    <div class="features">
        <h4>Key Features</h4>
        <ul>
            <li>Student Registration and Login</li>
            <li>Librarian Login</li>
            <li>Search Books in Library</li>
            <li>Issue Books to Students</li>
            <li>Return Books Management</li>
            <li>View Book Availability</li>
            <li>Secure Password Reset System</li>
        </ul>
    </div>

    <p>
    This project is developed as part of the academic curriculum to demonstrate the use of modern web technologies such as JSP, Servlets, MySQL, HTML, CSS, and Bootstrap for building dynamic web applications.
    </p>

</div>

<!-- FOOTER -->
<div class="footer">
    <p>© 2026 Kakatiya University College of Engineering and Technology</p>
    <p>Smart Library Management System</p>
</div>

</body>
</html>