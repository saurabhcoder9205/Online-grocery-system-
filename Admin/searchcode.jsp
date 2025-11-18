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
<nav>
<input type="checkbox" id="check">
<label for="check" class="checkbtn">
<i class="fas fa-bars"></i>
</label>
<label class="logo">BeMyShopper</label>
<ul>
<li><a class="active" href="AdminHome.jsp">Home</a></li>
</ul>
</nav>
<div class="container" id="container">
<div class="item">
<table>
<tr>
<td style="padding-left: 10px">Welcome:&nbsp;</td>
<td style="color: crimson; text-transform: uppercase; font-weight: bold"><% if(session.getAttribute("anm")==null) response.sendRedirect("AdminLogin.jsp");
else out.println(session.getAttribute("anm").toString());
%></td>
</tr>
</table>
</div>
<div class="item push">
<a href="AdminLogin.jsp" class="btn btn-success" role="button">LOGOUT</a>
</div>
</div>

<%@page import="java.sql.*" %>
<%
 
try{
int r; ResultSet rs; r=Integer.parseInt(request.getParameter("txttransid")); Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry="select * from payment where transid=?";
PreparedStatement ps=con.prepareStatement(qry); ps.setInt(1,r);
rs=ps.executeQuery(); if(rs.next())
{
%>
<h1 style="text-align: center; margin: 20px;">Payment Details</h1>
<div style="margin-bottom: 250px; margin-top: 50px; margin-left: 620px;">
<table>
<tr>
<td style="font-weight: 900"><%= " Transaction ID:-
"+rs.getString("transid")+"<br>" %></td>
</tr>
<tr>
<td style="font-weight: 900"><%= " Amount:- &#8377;"+rs.getString("amount")+"<br>" %></td>
</tr>
<tr>
<td style="font-weight: 900"><%= " Customer ID:- "+rs.getString("custid")+"<br>"
 
%></td>
 

</tr>
<tr>
<td style="font-weight: 900"><%= " Card Number:-
 
"+rs.getString("cardno")+"<br>" %></td>
</tr>
<tr>
<td style="font-weight: 900"><%= " Card Type:- "+rs.getString("cardtype")+"<br>"
 
%></td>



%></td>



<%
}
 
</tr>
<tr>
<td style="font-weight: 900"><%= " Bank Name:- "+rs.getString("banknm")+"<br>"

</tr>
</table>
</div>
 
else
{
out.println("Record Not Found");
}
 
}
catch(Exception ex)
{
out.println(ex);
}
%>

<section class="">
<!-- Footer -->
<footer class="text-center text-white" style="background-color: #0a4275;">
<!-- Grid container -->
<div class="container1 p-4 pb-0">
<!-- Section: CTA -->
<section class="">
<p>Admin Payment Details</p>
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
