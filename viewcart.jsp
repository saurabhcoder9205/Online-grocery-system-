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
</head>
<body>
<nav>
<input type="checkbox" id="check">
<label for="check" class="checkbtn">
<i class="fas fa-bars"></i>
</label>
<label class="logo">BeMyShopper</label>
<ul>
<li><a class="active" href="home.jsp">Home</a></li>
<li><a href="about.jsp">About</a></li>
<li><a href="contact.jsp">Contact</a></li>
<li><a href="feedback.jsp">Feedback</a></li>
<li><a href="FAQ.jsp">FAQ's</a></li>
<li><a href="viewcart.jsp">View Cart</a></li>
</ul>
</nav>
<div style="display: flex; width: 100vw; margin:0 auto;">
<div style="flex:1;">
<p style="background-color: #00fff0; font-weight: bolder; padding-left: 350px; font-size: 15px; "><i class="fas fa-shopping-bag"></i>&nbsp;&nbsp;&nbsp;&nbsp;A great place for grocery products | FLAT Rs.100 cashback on first 2 orders <span style="color:blue">Code: NEW100</p>
</div>
</div>
<div class="container" id="container">
<div class="item">
<table>
<tr>
<td style="padding-left: 10px">Welcome:&nbsp;</td>
<td style="color: crimson; text-transform: uppercase; font-weight: bold"><% if(session.getAttribute("cnm")==null)
response.sendRedirect("login.jsp"); else
out.println(session.getAttribute("cnm").toString());
 
%></td>
</tr>
</table>
</div>
<div class="item push">
<a href="logout.jsp" class="btn btn-success" role="button">LOGOUT</a>
</div>
<div class="dropdown">
<button class="btn btn-secondary dropdown-toggle" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
SETTINGS
</button>
<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
<li><a class="dropdown-item" href="changePassword.jsp">Change Password</a></li>
</ul>
</div>
</div>
<h1 style="text-align: center;">View Cart</h1>
<div class="alert alert-success alert-dismissible fade show" role="alert">
<strong>Congratulation!</strong> Your coupon code NEW100 is successfully auto applied.
<button type="button" class="btn-close" data-bs-dismiss="alert" aria- label="Close"></button>
</div>
<%@page import="java.sql.*"%>
<%! int q,total; %>
<%
try{
int cid; ResultSet rs,rs2; cid=Integer.parseInt(session.getAttribute("cid").toString()); Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry="select * from cartdetails where custid=?";
PreparedStatement ps=con.prepareStatement(qry); ps.setInt(1, cid);
rs=ps.executeQuery();
String qry2="select (sum(qty*price)-100) from cartdetails where custid=?"; PreparedStatement ps2=con.prepareStatement(qry2);
ps2.setInt(1, cid); rs2=ps2.executeQuery(); rs2.next(); total=rs2.getInt(1);
%>
<form action="payment.jsp">
<div style="padding-left: 150px">
<table>
 
<%
while(rs.next())
{
%>
<tr>
<td>
<% out.println("<img width='50' height='50' src=DisplayPhotoServlet?id=" + rs.getInt("prodid") + "></img> <p/>"); %>
</td>
<td>
<%= " Product ID: "+rs.getInt("prodid")+"<br>" %>
</td>
<td>
<%= " , Product Name: "+rs.getString("prodnm")+"<br>" %>
</td>
<td>
<%= " , Price: "+rs.getInt("price")+"<br>" %>
</td>
<td>
<%= " , Description: "+rs.getString("description")+"<br>" %>
</td>
<td>
<%= " , Purchase Date: "+rs.getString("purdate")+"<br>" %>
</td>
<td>
<% q=Integer.parseInt(rs.getString("qty")); %>
,&nbsp;Qty:<input type="number" value="<%=q %>" style="width:30px" />
</td>
</tr>

<%
}
}catch(Exception ex){ out.println(ex);
}
%>
</table>
</div>
<div style="padding-left: 150px; padding-bottom: 50px; padding-top: 50px;">
<table>
<tr>
<td style="text-transform: uppercase; font-weight: bold">Your Total Bill:&nbsp;&nbsp;&#8377</td>
<td style="text-transform: uppercase; font-weight: bold"><%=total %>
<%
session.setAttribute("bill", total);
%>
</td>
 
</tr>
<tr>
<td><a href="payment.jsp" class="btn btn-primary" role="button" style="margin-top: 2px;">Make Payment</a></td>
</tr>
</table>
</div>
</form>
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
