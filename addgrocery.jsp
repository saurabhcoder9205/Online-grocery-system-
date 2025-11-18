<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
<link rel="stylesheet" href="home.css">
<link rel="stylesheet" href="beforeLogin.css">
<link rel="stylesheet" href="login.css">
</head>
<body>
<div class="body">
<nav>
<input type="checkbox" id="check">
<label for="check" class="checkbtn">
<i class="fas fa-bars"></i>
</label>
<label class="logo">BeMyShopper</label>
<ul>
<li><a class="active" href="vendorhome.jsp">Home</a></li>
<li><a href="about.jsp">About</a></li>
<li><a href="contact.jsp">Contact</a></li>
<li><a href="feedback.jsp">Feedback</a></li>
</ul>
</nav>
<div class="container" id="container">
<div class="item">
<table>
<tr>
<td style="padding-left: 10px">Welcome:&nbsp;</td>
<td style="color: crimson; text-transform: uppercase; font-weight: bold"><% if(session.getAttribute("vnm")==null) response.sendRedirect("vendorLogin.jsp");
else out.println(session.getAttribute("vnm").toString());
%></td>
</tr>
</table>
</div>
<div class="item push">
<button type="button" class="btn btn-success">LOGOUT</button>
</div>
<div class="dropdown">
 
<button class="btn btn-secondary dropdown-toggle" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
SETTINGS
</button>
<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
<li><a class="dropdown-item" href="#">Change Password</a></li>
</ul>
</div>
</div>

<div class="wrapper">
<div class="title">Add Products</div>
<form action="addgroceryprod.jsp" enctype="multipart/form-data" method="post">
<%@page import="java.sql.*" %>
<%! int pid; %>
<%
try{
ResultSet rs; Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry="select max(productid) from grocery";
PreparedStatement ps=con.prepareStatement(qry);
rs=ps.executeQuery(); if(rs.next())
{
pid=rs.getInt(1); pid++;
}
}catch(Exception ex)
{
out.println(ex);
}
%>

<div class="field">
<input type="text" name="txtprodid" value="<%=pid %>" readonly="true" required>
</div>
<div class="field">
<input type="text" name="txtprodnm" required>
<label>Product Name</label>
</div>
<div class="field">
<input type="text" name="txtprice" required>
<label>Price</label>
</div>
<div class="field">
 
<input type="text" name="txtdesc" required>
<label>Description</label>
</div>
<div class="field" title="Select Image">
<input type="file" name="picfile" required>
<label></label>
</div>
<div class="field">
<input type="submit" value="Save">
</div>
</form>
</div>
</div>
</div>
<section class="">
<!-- Footer -->
<footer class="text-center text-white" style="background-color: #0a4275;">
<!-- Grid container -->
<div class="container1 p-4 pb-0">
<!-- Section: CTA -->
<section class="">
<p class="d-flex justify-content-center align-items-center">
<span class="me-3">Register for free</span>
<button type="button" class="btn btn-outline-light btn-rounded"> Sign up!
</button>
</p>
</section>
<!-- Section: CTA -->
</div>
<!-- Grid container -->

<!-- Copyright -->
<div class="text-center p-3" style="background-color: rgba(0, 0, 0, 0.2);">
© 2021 Copyright:
<a class="text-white" href="index.jsp">BeMyShopper.com</a>
</div>
<!-- Copyright -->
</footer>
<!-- Footer -->
</section>

<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"
></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.min.js"></script>
</body>
</html>
