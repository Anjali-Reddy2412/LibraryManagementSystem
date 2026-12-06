<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

<title>Manage Students</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">

<style>
body{
  font-family:Arial;
  margin:0;
}

/* HEADER */
.header{
  background:#0B3C5D;
  padding:18px 25px;
  display:flex;
  align-items:center;
  border-bottom:5px solid #D4AF37;
  color:white;
}

.dashboard-title{
  flex:1;
  text-align:center;
  margin-right:80px;
}

.dashboard-title h1{
  margin:0;
  font-size:28px;
}

.dashboard-title h2{
  margin:0;
  font-size:20px;
}

.logout-btn{
  background:white;
  color:#0B3C5D;
  border:none;
  padding:8px 15px;
  border-radius:5px;
  font-weight:bold;
}

/* BACKGROUND */
.dashboard-area{
  background-image:url("Images/librarianpic3.jpg");
  background-size:cover;
  background-position:center;
  min-height:90vh;
  padding:40px 0;
}

/* CONTENT BOX */
.content-box{
  background:rgba(255,255,255,0.95);
  padding:30px;
  border-radius:10px;
  border:2px solid #0B3C5D;
}

/* TABLE */
table{
  background:white;
}

table tr:hover{
  background:#f1f1f1;
}

th{
  background:#0B3C5D;
  color:white;
  text-align:center;
}

td{
  vertical-align:middle;
}

/* ACTION BUTTONS */
.action-buttons{
  display:flex;
  gap:5px;
  justify-content:center;
}

.action-buttons button,
.action-buttons a{
  font-size:12px;
  padding:5px 8px;
}

/* STATS BOX */
.stats-box{
  background:#0B3C5D;
  color:white;
  padding:10px;
  border-radius:8px;
  text-align:center;
  font-size:18px;
  margin-bottom:20px;
}

</style>

</head>
<body>

<!-- HEADER -->
<div class="header">
  <div>
    <a href="LibrarianDashboard.jsp">
      <button class="logout-btn">Dashboard</button>
    </a>
  </div>
  <div class="dashboard-title">
    <h1>KUCET LIBRARY MANAGEMENT SYSTEM</h1>
    <h2>Manage Students</h2>
  </div>
</div>

<!-- BODY -->
<div class="dashboard-area">
  <div class="container">
    <div class="content-box">

      <!-- SEARCH -->
      <h3>Search Student</h3>
      <form method="get" action="ManageStudents.jsp" class="mb-4">
        <div class="row">
          <div class="col-md-10">
            <input type="text" name="search" class="form-control" placeholder="Search by Name / Email / Roll No / Department">
          </div>
          <div class="col-md-2">
            <button class="btn btn-primary w-100">Search</button>
          </div>
        </div>
      </form>

      <!-- STUDENT TABLE -->
      <table class="table table-bordered table-striped text-center">
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Email</th>
          <th>Department</th>
          <th>Roll No</th>
          <th>Action</th>
        </tr>

        <%
          try{
            String search=request.getParameter("search");
            Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);

            PreparedStatement ps;
            if(search!=null && !search.trim().equals("")){
              ps=con.prepareStatement(
                "select * from student_master where name like ? or department like ? or rollno like ?");
              ps.setString(1,"%"+search+"%");
              ps.setString(2,"%"+search+"%");
              ps.setString(3,"%"+search+"%");
            }else{
              ps=con.prepareStatement("select * from student_master");
            }

            ResultSet rs=ps.executeQuery();
            while(rs.next()){
        %>

        <form action="UpdateStudentServlet" method="post">
        <tr>
          <input type="hidden" name="id" value="<%=rs.getInt("student_id")%>">

          <td><%=rs.getInt("student_id")%></td>
          <td><input type="text" name="name" value="<%=rs.getString("name")%>" class="form-control"></td>
          <td><input type="email" name="email" value="<%=rs.getString("email")%>" class="form-control"></td>
          <td><input type="text" name="department" value="<%=rs.getString("department")%>" class="form-control"></td>
          <td><input type="text" name="roll_no" value="<%=rs.getString("roll_no")%>" class="form-control"></td>

          <td>
            <div class="action-buttons">
              <button class="btn btn-success btn-sm">Update</button>
              <a href="DeleteStudentServlet?id=<%=rs.getInt("student_id")%>" class="btn btn-danger btn-sm"
                 onclick="return confirm('Delete this student?')">Delete</a>
            </div>
          </td>

        </tr>
        </form>

        <%
            }
          }catch(Exception e){
            out.println(e);
          }
        %>

      </table>

    </div>
  </div>
</div>

</body>
</html>