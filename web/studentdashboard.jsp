<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*"%>
<%
String name = (String)session.getAttribute("name");
String rollno = (String)session.getAttribute("rollno");

if(name==null || rollno==null){
    response.sendRedirect("studentlogin.jsp");
}

// Check for unread notifications
boolean hasUnread = false;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);
    PreparedStatement ps = con.prepareStatement(
        "SELECT COUNT(*) FROM notifications WHERE rollno=? AND status='Unread'"
    );
    ps.setString(1, rollno);
    ResultSet rs = ps.executeQuery();
    if(rs.next() && rs.getInt(1) > 0){
        hasUnread = true;
    }
    con.close();
} catch(Exception e){ out.println(e); }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard - Smart Library</title>

    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

    <style>
        body{
            font-family: Arial;
            margin:0;
            background:#F4F6F9;
        }

        /* HEADER */
        .header{
            background:#0B3C5D;
            padding:18px 25px;
            display:flex;
            align-items:center;
            justify-content:space-between;
            border-bottom:5px solid #D4AF37;
            color:white;
        }

        .dashboard-title{
            text-align:center;
            flex:1;
        }

        .dashboard-title h1{
            margin:0;
            font-size:30px;
            font-weight:700;
            letter-spacing:1px;
        }

        .dashboard-title h2{
            margin:3px 0 0 0;
            font-size:22px;
            font-weight:500;
            letter-spacing:0.5px;
        }

        /* MENU */
        .menu{
            position:relative;
            display:inline-block;
        }

        .menu-btn{
            background:white;
            color:#0B3C5D;
            border:none;
            padding:8px 15px;
            border-radius:5px;
            font-weight:bold;
            cursor:pointer;
            position:relative;
        }

        /* RED DOT */
        .red-dot{
            display:inline-block;
            width:10px;
            height:10px;
            background:red;
            border-radius:50%;
            position:absolute;
            top:3px;
            right:3px;
        }

        .menu-content{
            display:none;
            position:absolute;
            right:0;
            background:white;
            min-width:180px;
            box-shadow:0 6px 12px rgba(0,0,0,0.2);
            border-radius:5px;
            z-index:1;
        }

        .menu-content a{
            color:#0B3C5D;
            padding:10px 15px;
            text-decoration:none;
            display:block;
            position:relative;
        }

        /* Inline red dot on link */
        .red-dot-inline{
            display:inline-block;
            width:8px;
            height:8px;
            background:red;
            border-radius:50%;
            margin-left:5px;
        }

        .menu-content a:hover{
            background:#F4F6F9;
        }

        .menu:hover .menu-content{
            display:block;
        }

        /* DASHBOARD AREA */
        .dashboard-area{
            background-image: url("Images/librarypic7.jpg"); 
            background-size: cover;
            background-position: center;
            padding:60px 0;
        }

        /* WELCOME BOX */
        .welcome-box{
            background: rgba(255,255,255,0.95);
            padding: 15px 25px;
            border-radius: 8px;
            display: inline-block;
            margin-bottom: 30px;
            border:2px solid #0B3C5D;
            color: #0B3C5D;
            font-weight:bold;
            text-align:center;
        }

        /* DASHBOARD CARDS */
        .dashboard-card{
            height:200px;
            border:2px solid #0B3C5D;
            border-radius:8px;
            padding:20px;
            background: rgba(255,255,255,0.95);
            display:flex;
            flex-direction:column;
            justify-content:space-between;
            transition:0.3s;
        }

        .dashboard-card:hover{
            transform:scale(1.05);
            box-shadow:0 6px 18px rgba(0,0,0,0.3);
        }

        .dashboard-card h5{
            color:#0B3C5D;
            font-weight:bold;
        }

        .dashboard-card p{
            font-size:14px;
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

        /* Center welcome box in the container */
        .dashboard-container{
            display:flex;
            flex-direction:column;
            align-items:center;
        }
    </style>
</head>

<body>

<!-- HEADER -->
<div class="header">
    <div class="dashboard-title">
        <h1>KUCET LIBRARY MANAGEMENT SYSTEM</h1>
        <h2>Student Dashboard</h2>
    </div>

    <div class="menu">
        <button class="menu-btn">☰
            <% if(hasUnread){ %>
                <span class="red-dot"></span>
            <% } %>
        </button>

        <div class="menu-content">
            <a href="StudentProfile.jsp">👤 Profile</a>
            <a href="NotificationServlet">🔔 Notifications
                <% if(hasUnread){ %>
                    <span class="red-dot-inline"></span>
                <% } %>
            </a>
            <a href="help.jsp">❓ Help</a>
            <a href="StudentLogoutServlet">🚪 Logout</a>
        </div>
    </div>
</div>

<!-- DASHBOARD AREA -->
<div class="dashboard-area">
    <div class="container dashboard-container">

        <div class="welcome-box">
            Welcome <b><%=name%></b>, Roll No: <b><%=rollno%></b>
        </div>

        <div class="row g-4">

            <!-- RESERVE BOOK -->
            <div class="col-lg-3 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <h5>📌 Reserve Book</h5>
                    <p>Search and reserve books from the library</p>
                    <a href="Reservebook.jsp" class="btn btn-primary">Open</a>
                </div>
            </div>

            <!-- BOOK HISTORY -->
            <div class="col-lg-3 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <h5>📜 Book History</h5>
                    <p>View all books you have borrowed</p>
                    <a href="BookHistory.jsp" class="btn btn-primary">Open</a>
                </div>
            </div>

            <!-- FINE HISTORY -->
            <div class="col-lg-3 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <h5>💰 Fine History</h5>
                    <p>Check fines for late book returns</p>
                    <a href="fineHistory.jsp" class="btn btn-primary">Open</a>
                </div>
            </div>

            <!-- MY CONTRIBUTIONS -->
            <div class="col-lg-3 col-md-6 col-sm-12">
                <div class="dashboard-card">
                    <h5>📚 My Contributions</h5>
                    <p>Books you donated to the library</p>
                    <a href="MyContribution.jsp" class="btn btn-primary">Open</a>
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