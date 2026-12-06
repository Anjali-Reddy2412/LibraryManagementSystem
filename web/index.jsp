<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>

<title>Smart Library Management System</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>

body{
font-family: Arial;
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

/* CENTER WHITE BOX */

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
color:#444;
}

/* MENU ICON */

.menu-icon{
font-size:28px;
cursor:pointer;
color:white;
}

/* SIDE MENU */

.side-menu{
height:100%;
width:0;
position:fixed;
top:0;
right:0;
background:#0B3C5D;
overflow-x:hidden;
transition:0.3s;
padding-top:60px;
z-index:1;
}

.side-menu a{
padding:12px 25px;
text-decoration:none;
font-size:18px;
color:white;
display:block;
}

.side-menu a:hover{
background:#f1c40f;
color:black;
}

.close-btn{
position:absolute;
top:10px;
right:25px;
font-size:30px;
color:white;
}

/* LIBRARY BACKGROUND SECTION */

.background-section{
background-image:url("Images/librarypic2.jpg");
background-size:cover;
background-position:center;
padding:60px 0;
}

/* MAIN CONTENT BOX */

/* MAIN CONTENT BOX */

.content{
background:rgba(255,255,255,0.95);
padding:30px;          /* reduced padding */
max-width:750px;       /* smaller width */
margin:auto;
border-radius:10px;
box-shadow:0 5px 15px rgba(0,0,0,0.3);
text-align:center;
border:2px solid #0B3C5D;
}

/* Heading */

.content h2{
color:#0b3d91;
margin-bottom:15px;
font-size:24px;        /* slightly smaller */
}

/* Paragraph */

.content p{
font-size:15px;        /* smaller text */
line-height:1.6;
color:#444;
}

/* FOOTER */

.footer{
background:#0B3C5D;
color:white;
text-align:center;
padding:15px;
border-top:5px solid #D4AF37;
font-size:14px;
}

</style>

<script>

function openMenu(){
document.getElementById("menu").style.width="250px";
}

function closeMenu(){
document.getElementById("menu").style.width="0";
}

</script>

</head>

<body>

<!-- HEADER -->

<div class="header">

<div style="width:40px;"></div>

<div class="logo-container">

<img src="Images/kucet 2 logo.jpg">

<div class="logo-text">

<h1>KAKATIYA UNIVERSITY</h1>

<h2>COLLEGE OF ENGINEERING AND TECHNOLOGY</h2>

<p>Warangal - 506009, Telangana, India</p>

</div>

</div>

<span class="menu-icon" onclick="openMenu()">☰</span>

</div>

<!-- SIDE MENU -->

<div id="menu" class="side-menu">

<a href="javascript:void(0)" class="close-btn" onclick="closeMenu()">&times;</a>

<a href="studentlogin.jsp">Student Login</a>

<a href="librarianlogin.jsp">Librarian Login</a>

<a href="About.jsp">About Library</a>

<a href="Help.jsp">Help</a>

</div>

<!-- BACKGROUND SECTION -->

<div class="background-section">

<div class="content">

<h2>Welcome to KUCET Library</h2>

<p>
The KUCET Central Library is one of the most important academic resources of the college. 
It provides students, faculty members, and researchers with access to a wide range of 
books, journals, magazines, and digital resources.
</p>

<p>
Our library contains thousands of textbooks, reference materials, competitive examination 
books, and research journals covering various fields such as Computer Science, Engineering, 
Sciences, and Humanities.
</p>

<p>
The library offers a peaceful and well-organized environment for studying and reading. 
Students are encouraged to use the reading halls, digital resources, and reference sections 
to improve their learning experience.
</p>

<p>
The main objective of the college library is to promote reading habits, support academic 
excellence, and provide easy access to knowledge resources.
</p>

</div>

</div>

<!-- FOOTER -->

<div class="footer">

<p>
© 2026 Kakatiya University College of Engineering and Technology.
All Rights Reserved.
</p>

<p>
Developed by Department of Computer Science & Engineering
</p>

</div>

</body>
</html>