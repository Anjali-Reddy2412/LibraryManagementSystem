<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

<title>Manage Books</title>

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

/* IMAGE STYLING */
.book-img{
  width:60px;
  height:80px;
  object-fit:cover;
  border-radius:5px;
  border:1px solid #ccc;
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

/* BADGES */
.badge-issued{
  background:#FFC107;
  color:#212529;
  font-weight:bold;
}

.badge-available{
  background:#28A745;
  color:white;
  font-weight:bold;
}

</style>

</head>

<body>

<!-- HEADER -->
<div class="header">

  <!-- LEFT DASHBOARD BUTTON -->
  <div>
    <a href="LibrarianDashboard.jsp">
      <button class="logout-btn">Dashboard</button>
    </a>
  </div>

  <!-- CENTER TITLE -->
  <div class="dashboard-title">
    <h1>KUCET LIBRARY MANAGEMENT SYSTEM</h1>
    <h2>Manage Books</h2>
  </div>

</div>

<!-- BODY -->
<div class="dashboard-area">
  <div class="container">
    <div class="content-box">

      <%
        int totalBooks = 0;
        try{
          Class.forName("com.mysql.cj.jdbc.Driver");

Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);
          PreparedStatement psCount = con.prepareStatement(
            "select SUM(total) as totalBooks from books");
          ResultSet rsCount = psCount.executeQuery();
          if(rsCount.next()){
            totalBooks = rsCount.getInt("totalBooks");
          }
        }catch(Exception e){
          out.println(e);
        }
      %>

      <!-- TOTAL BOOKS COUNTER -->
      <div class="stats-box">
        Total Books in Library : <b><%=totalBooks%></b>
      </div>

      <!-- ADD BOOK -->
      <h3>Add Book</h3>
      <form action="AddBookServlet" method="post" enctype="multipart/form-data">
        <div class="row mb-3">
          <div class="col">
            <input type="text" name="title" class="form-control" placeholder="Title" required>
          </div>
          <div class="col">
            <input type="text" name="author" class="form-control" placeholder="Author" required>
          </div>
          <div class="col">
            <input type="text" name="category" class="form-control" placeholder="Category" required>
          </div>
          <div class="col">
            <input type="number" name="total" class="form-control" placeholder="Total Books" required>
          </div>
          <div class="col">
            <input type="file" name="image" class="form-control">
          </div>
          <div class="col">
            <button class="btn btn-success">Add</button>
          </div>
        </div>
      </form>

      <hr>

      <!-- UPLOAD EXCEL -->
      <h3>Upload Books from Excel</h3>
      <form action="UploadBooksServlet" method="post" enctype="multipart/form-data">
        <div class="row mb-3">
          <div class="col-md-8">
           <input type="file" name="excelFile" accept=".csv" required>
          </div>
          <div class="col-md-4">
            <button class="btn btn-primary w-100">Upload</button>
          </div>
        </div>
      </form>
      <p>Note: Excel must have columns: title, author, category, total</p>

      <hr>

      <!-- SEARCH -->
      <h3>Search Book</h3>
      <form method="get" action="ManageBooks.jsp" class="mb-4">
        <div class="row">
          <div class="col-md-10">
            <input type="text" name="search" class="form-control" placeholder="Search by Title / Author / Category">
          </div>
          <div class="col-md-2">
            <button class="btn btn-primary w-100">Search</button>
          </div>
        </div>
      </form>

      <!-- BOOK TABLE -->
      <table class="table table-bordered table-striped text-center">
        <tr>
          <th>ID</th>
          <th>Title</th>
          <th>Author</th>
          <th>Category</th>
          <th>Total</th>
          <th>Issued</th>
          <th>Available</th>
          <th>Image</th>
          <th>Action</th>
        </tr>

        <%
          try{
            String search=request.getParameter("search");
            Connection con = DriverManager.getConnection(
    System.getenv("LIBRARY_DB_URL"),
    System.getenv("LIBRARY_DB_USER"),
    System.getenv("LIBRARY_DB_PASSWORD")
);
            PreparedStatement ps;
            if(search!=null && !search.trim().equals("")){
              ps=con.prepareStatement(
                "select * from books where title like ? or author like ? or category like ?");
              ps.setString(1,"%"+search+"%");
              ps.setString(2,"%"+search+"%");
              ps.setString(3,"%"+search+"%");
            }else{
              ps=con.prepareStatement("select * from books");
            }
            ResultSet rs=ps.executeQuery();
            while(rs.next()){
              int total=rs.getInt("total");
              int available=rs.getInt("available");
              int issued=total-available;

              String img = rs.getString("image");
              if(img==null || img.trim().equals("")) {
                  img = "default-book.png"; // fallback
              }
        %>

        <form action="UpdateBookServlet" method="post">
        <tr>
          <input type="hidden" name="id" value="<%=rs.getInt("book_id")%>">

          <td><%=rs.getInt("book_id")%></td>
          <td><input type="text" name="title" value="<%=rs.getString("title")%>" class="form-control"></td>
          <td><input type="text" name="author" value="<%=rs.getString("author")%>" class="form-control"></td>
          <td><input type="text" name="category" value="<%=rs.getString("category")%>" class="form-control"></td>
          <td><input type="number" name="total" value="<%=total%>" class="form-control"></td>
          <td><span class="badge badge-issued"><%=issued%></span></td>
          <td><span class="badge badge-available"><%=available%></span></td>

          <td>
            <img src="BookImageServlet?id=<%=rs.getInt("book_id")%>" class="book-img">
          </td>

          <td>
            <div class="action-buttons">
              <button class="btn btn-success btn-sm">Update</button>
              <a href="DeleteBookServlet?id=<%=rs.getInt("book_id")%>" class="btn btn-danger btn-sm"
                 onclick="return confirm('Delete this book?')">Delete</a>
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