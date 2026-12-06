<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Student Login - Smart Library</title>

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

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
    padding:80px 0;
}

/* LOGIN BOX */
.login-box{
    background:rgba(255,255,255,0.95);
    width:380px;
    margin:auto;
    padding:30px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
    border:2px solid #0B3C5D;
}

.login-box h3{
    text-align:center;
    margin-bottom:25px;
    color:#0B3C5D;
    font-weight:bold;
}

/* TEXT FIELD STYLE */
/* TEXT FIELD STYLE */
.form-control{
    border:2px solid #0B3C5D;
    transition:0.3s;
    background:white; /* make it white like registration page */
    color:#0B3C5D;
}

/* HOVER */
.form-control:hover{
    border-color:#D4AF37;
}

/* FOCUS */
.form-control:focus{
    border-color:#0B3C5D;
    box-shadow:0 0 5px rgba(11,60,93,0.4);
    outline:none;
}

/* LOGIN BUTTON */
.btn-login{
    background:#0B3C5D;
    color:white;
    width:100%;
}

.btn-login:hover{
    background:#072b44;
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

/* PASSWORD FIELD TOGGLE (OPTIONAL) */
.password-field{
    position:relative;
}

.eye-icon{
    position:absolute;
    right:10px;
    top:8px;
    cursor:pointer;
    font-size:18px;
}
</style>

<script>
function togglePassword(id){
    var field=document.getElementById(id);
    if(field.type==="password"){
        field.type="text";
    }else{
        field.type="password";
    }
}
</script>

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
    <p>Warangal - 506009, Telangana, India</p>
</div>
</div>

<div style="width:80px;"></div>
</div>

<!-- BACKGROUND SECTION -->
<div class="background-section">
<div class="login-box">

<h3>Student Login</h3>

<form action="StudentLoginServlet" method="post">

<div class="mb-3">
<label>Student ID</label>
<input type="text" name="rollno" class="form-control" required>
</div>

<div class="mb-3">
<label>Password</label>
<div class="password-field">
<input type="password" id="password" name="password" class="form-control" required>
<span class="eye-icon" onclick="togglePassword('password')">👁</span>
</div>
</div>

<button type="submit" class="btn btn-login">Login</button>

</form>

<div style="text-align:center; margin-top:15px;">
<p>New User? <a href="studentregistration.jsp">Register Here</a></p>
<a href="forgotpassword.jsp">Forgot Password?</a>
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