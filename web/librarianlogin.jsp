<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<title>Librarian Login - Smart Library</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>

body{
    font-family: Arial;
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

/* LOGIN BOX */

.login-box{
    background: rgba(255,255,255,0.95); /* slightly opaque white */
    width:420px;
    margin:80px auto;
    padding:30px;
    border-radius:10px;
    box-shadow:0 5px 15px rgba(0,0,0,0.3);
    border:2px solid #0B3C5D;
}

.login-box h3{
    text-align:center;
    margin-bottom:25px;
    color:#0B3C5D;
}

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

.form-control{
    border:2px solid #0B3C5D;
    background:white;
    color:#0B3C5D;
    transition:0.3s;
}

.form-control:hover{
    border-color:#D4AF37;
}

.form-control:focus{
    border-color:#0B3C5D;
    box-shadow:0 0 5px rgba(11,60,93,0.4);
    outline:none;
}

.btn-login{
    background:#0B3C5D;
    color:white;
    width:100%;
    font-weight:bold;
}

/* FOOTER */

.footer{
    background:#0B3C5D;
    color:white;
    text-align:center;
    padding:15px;
    border-top:5px solid #D4AF37;
    position: relative;
}

</style>

<script>
/* SHOW / HIDE PASSWORD */
function togglePassword(){
    var pass=document.getElementById("password");
    if(pass.type==="password"){
        pass.type="text";
    } else{
        pass.type="password";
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
            <p>Warangal - 506009, Telangana</p>
        </div>
    </div>

    <div style="width:80px;"></div>
</div>

<!-- LOGIN FORM -->
<div class="login-box">

    <h3>Librarian Login</h3>

    <form action="LibrarianLoginServlet" method="post">

        <div class="mb-3">
            <label>Username</label>
            <input type="text" name="username" class="form-control" placeholder="Enter Username" required>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <div class="password-field">
                <input type="password" id="password" name="password" class="form-control" placeholder="Enter Password" required>
                <span class="eye-icon" onclick="togglePassword()">👁</span>
            </div>
        </div>

        <button type="submit" class="btn btn-login">Login</button>

    </form>

</div>

<!-- FOOTER -->
<div class="footer">
    <p>© 2026 Kakatiya University College of Engineering and Technology</p>
    <p>Smart Library Management System</p>
</div>

</body>
</html>