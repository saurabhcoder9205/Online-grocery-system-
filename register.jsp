<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
<link rel="stylesheet" href="beforeLogin.css">
<link rel="stylesheet" href="registration.css">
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
<li><a class="active" href="index.jsp">Home</a></li>
<li><a href="about.jsp">About</a></li>
<li><a href="contact.jsp">Contact</a></li>
<li><a href="feedback.jsp">Feedback</a></li>
<li><a href="FAQ.jsp">FAQ's</a></li>
</ul>
</nav>

<div style="display: flex; width: 98.5vw; margin:0 auto;">
<div style="flex:1;">
<p style="background-color: #00fff0; height: 4.5vh; font-weight: bolder; padding-left: 350px; padding-top: 3px; font-size: 15px; "><i class="fas fa-shopping- bag"></i>&nbsp;&nbsp;&nbsp;&nbsp;A great place for grocery products | FLAT Rs.100 cashback on first 2 orders <span style="color:blue">Code: NEW100</p>
</div>
<div class="dropdown" style="padding-right: 4px;">
<button class="btn btn-primary dropdown-toggle" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
SIGN UP
</button>
<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
<li><a class="dropdown-item" href="registration.jsp">Customer</a></li>
<li><a class="dropdown-item" href="vendorRegisteration.jsp">Vendor</a></li>
</ul>
 
</div>

<div class="dropdown" style="padding-right: 1px;">
<button class="btn btn-primary dropdown-toggle" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
LOGIN IN
</button>
<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
<li><a class="dropdown-item" href="login.jsp">Customer</a></li>
<li><a class="dropdown-item" href="vendorLogin.jsp">Vendor</a></li>
</ul>
</div>
</div>
<div class="container">
<div class="title">Customer Registration</div>
<div class="content">
<form action="custreg.jsp">
<%@page import="java.sql.*" %>
<%! int cid; %>
<%
try{
ResultSet rs; Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry="select max(custid) from custregisteration";
PreparedStatement ps=con.prepareStatement(qry);

rs=ps.executeQuery(); if(rs.next())
{
cid=rs.getInt(1); cid++;
}
}catch(Exception ex)
{
out.println(ex);
}
%>
<div class="user-details">
<div class="input-box">
<span class="details">Customer ID</span>
<input type="text" name="txtcustid" value="<%=cid %>" readonly="true" required>
</div>
<div class="input-box">
<span class="details">Full Name</span>
<input type="text" name="txtname" placeholder="Enter your name" required>
 
</div>
<div class="input-box">
<span class="details">Email</span>
<input type="text" name="txtemail" placeholder="Enter your email" required>
</div>
<div class="input-box">
<span class="details">Phone Number</span>
<input type="text" name="txtphno" placeholder="Enter your number" required>
</div>
<div class="input-box">
<span class="details">Date Of Birth</span>
<input type="text" name="txtdob" placeholder="Enter your DOB" required>
</div>
<div class="input-box">
<span class="details">Password</span>
<input type="password" name="txtpass" placeholder="Enter your password" required>
</div>
</div>
<div class="button">
<input type="submit" value="Register">
</div>
</form>
</div>
</div>
</div>
<br />
<br />
<br />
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
