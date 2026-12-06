<%@ page import="java.sql.*,java.util.Base64" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
String rollno = (String)session.getAttribute("rollno");

if(rollno == null){
    response.sendRedirect("studentlogin.jsp");
    return;
}

String name="";
String department="";
String mobile="";
String father="";
String mother="";
String email="";
String photoBase64="";

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM student_master WHERE rollno=?"
    );
    ps.setString(1,rollno);

    ResultSet rs = ps.executeQuery();
    if(rs.next()){
        name = rs.getString("name");
        department = rs.getString("department");
        mobile = rs.getString("mobile_no");
        father = rs.getString("father_name");

        byte[] imgBytes = rs.getBytes("photo");
        if(imgBytes != null){
            photoBase64 = Base64.getEncoder().encodeToString(imgBytes);
        }
    }
    rs.close();
    ps.close();

    PreparedStatement ps2 = con.prepareStatement(
        "SELECT email FROM students_login WHERE rollno=?"
    );
    ps2.setString(1,rollno);

    ResultSet rs2 = ps2.executeQuery();
    if(rs2.next()){
        email = rs2.getString("email");
    }
    rs2.close();
    ps2.close();

    con.close();
}catch(Exception e){
    out.println(e);
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Student Profile - Smart Library</title>

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>
body{
    font-family:Arial;
    margin:0;
}

/* HEADER */
.header{
    background:#0B3C5D;
    padding:15px 25px;
    display:flex;
    align-items:center;
    justify-content:center;
    border-bottom:5px solid #D4AF37;
    color:white;
    position:relative;
}

.back-btn{
    position:absolute;
    left:20px;
    top:50%;
    transform:translateY(-50%);
    background:#D4AF37;
    color:black;
    border:none;
    padding:8px 15px;
    border-radius:5px;
    font-weight:bold;
    text-decoration:none;
}

.back-btn:hover{
    background:#c19c2f;
    color:black;
}

/* BACKGROUND SECTION */
.background-section{
    background-image:url("Images/librarypic2.jpg");
    background-size:cover;
    background-position:center;
    min-height:calc(100vh - 60px);
    display:flex;
    justify-content:center;
    align-items:flex-start;
    padding:40px 0;
}

/* PROFILE CARD */
.profile-container{
    width:100%;
    max-width:450px;
}

.profile-card{
    background:white;
    border-radius:10px;
    padding:30px;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
    border:2px solid #0B3C5D;
}

.profile-card h3{
    text-align:center;
    color:#0B3C5D;
    margin-bottom:20px;
}

.profile-photo{
    display:block;
    margin:auto;
    width:120px;
    height:120px;
    border-radius:50%;
    object-fit:cover;
    border:3px solid #D4AF37;
    margin-bottom:20px;
}

.profile-details{
    display:flex;
    flex-direction:column;
    gap:10px;
    align-items:center; /* center the block */
}

.profile-row{
    display:flex;
    width:100%;
    max-width:350px; /* limit row width */
    justify-content:flex-start; /* label and value start aligned */
}

.profile-row span{
    font-weight:bold;
    color:#0B3C5D;
    width:130px; /* fixed width for labels, aligns all start lines */
    text-align:left;
}

.profile-value{
    text-align:left;
    flex:1; /* value takes remaining space */
}

.footer{
    background:#0B3C5D;
    color:white;
    text-align:center;
    padding:15px;
    border-top:5px solid #D4AF37;
    font-size:14px;
    position:relative;
    bottom:0;
    width:100%;
    margin-top:0;
}
</style>

</head>
<body>

<div class="header">
    <h2>SMART LIBRARY MANAGEMENT SYSTEM</h2>
    <a href="studentdashboard.jsp" class="back-btn">Back</a>
</div>

<div class="background-section">
    <div class="profile-container">
        <div class="profile-card">
            <h3>STUDENT PROFILE</h3>

            <img src="data:image/jpeg;base64,<%=photoBase64%>" class="profile-photo">

            <div class="profile-details">
                <div class="profile-row">
                    <span>Roll Number :</span>
                    <div class="profile-value"><%=rollno%></div>
                </div>
                <div class="profile-row">
                    <span>Name :</span>
                    <div class="profile-value"><%=name%></div>
                </div>
                <div class="profile-row">
                    <span>Email :</span>
                    <div class="profile-value"><%=email%></div>
                </div>
                <div class="profile-row">
                    <span>Department :</span>
                    <div class="profile-value"><%=department%></div>
                </div>
                <div class="profile-row">
                    <span>Mobile Number :</span>
                    <div class="profile-value"><%=mobile%></div>
                </div>
                <div class="profile-row">
                    <span>Father Name :</span>
                    <div class="profile-value"><%=father%></div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="footer">
    <p>© 2026 Kakatiya University College of Engineering and Technology</p>
    <p>Smart Library Management System</p>
</div>

</body>
</html>