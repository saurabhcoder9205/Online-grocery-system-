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
<h1 style="text-align: center; margin: 20px;">Make Payment Through Credit/Debit Card</h1>
<div style="padding-left: 500px">
<form action="Receipt.jsp">
<%@page import="java.sql.*" %>
<%! int tid; %>
<%
try{
ResultSet rs; Class.forName("oracle.jdbc.driver.OracleDriver"); Connection con =
DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE","grocery", "grocery"); String qry="select max(transid) from payment";
PreparedStatement ps=con.prepareStatement(qry);

rs=ps.executeQuery(); if(rs.next())
{
tid=rs.getInt(1); tid++;
}
}catch(Exception ex)
{
out.println(ex);
}
%>
<table>
<tr>
<td style="font-weight: 900">Transaction ID</td>
<td><input type="text" name="txttrans" style="border-radius: 5px; margin: 5px; height: 25px; width: 100%; border: 1px solid #ccc; border-bottom-width: 2px; font-size: 16px; transition: all 0.3s ease;" value="<%=tid %>" readonly="true"/></td>
 
</tr>
<tr>
<td style="font-weight: 900">Amount</td>
<td><input type="text" name="txtamt" style="border-radius: 5px; margin: 5px; height: 25px; width: 100%; border: 1px solid #ccc; border-bottom-width: 2px; font-size: 16px; transition: all 0.3s ease;" value="<%=session.getAttribute("bill").toString() %>" readonly="true" /></td>
</tr>
<tr>
<td style="font-weight: 900">CardNo</td>
<td><input type="text" name="txtcardno" style="border-radius: 5px; margin: 5px; height: 25px; width: 100%; border: 1px solid #ccc; border-bottom-width: 2px; font-size: 16px; transition: all 0.3s ease;"/></td>
</tr>
<tr>
<td style="font-weight: 900">CardType</td>
<td>
<select name="txtctype" style="border-radius: 5px; margin: 5px; height: 25px; width: 100%; border: 1px solid #ccc; border-bottom-width: 2px; font-size: 16px; transition: all 0.3s ease;">
<option value="Debit">Debit</option>
<option value="Credit">Credit</option>
</select>
</td>
</tr>
<tr>
<td style="font-weight: 900">Bank Name</td>
<td>
<select name="banknm" style="border-radius: 5px; margin: 5px; height: 25px; width: 100%; border: 1px solid #ccc; border-bottom-width: 2px; font-size: 16px; transition: all 0.3s ease;">
<option value="SBI">SBI</option>
<option value="ICICI">ICICI</option>
<option value="HDFC">HDFC</option>
<option value="PNB">PNB</option>
</select>
</td>
</tr>
<tr>
<td style="font-weight: 900">CVV</td>
<td><input type="password" name="txtcvv" style="border-radius: 5px; margin: 5px; height: 25px; width: 100%; border: 1px solid #ccc; border-bottom-width: 2px; font-size: 16px; transition: all 0.3s ease;"/></td>
</tr>
<tr>
<td style="font-weight: 900">Card Holder Name</td>
<td><input type="text" name="txtchname" style="border-radius: 5px; margin: 5px; height: 25px; width: 100%; border: 1px solid #ccc; border-bottom-width: 2px; font-size: 16px; transition: all 0.3s ease;"/></td>
</tr>
<tr>
 
<td style="font-weight: 900">Valid Upto</td>
<td><input type="text" name="txtvupto" style="border-radius: 5px; margin: 5px; height: 25px; width: 100%; border: 1px solid #ccc; border-bottom-width: 2px; font-size: 16px; transition: all 0.3s ease;"/></td>
</tr>
<tr>
<td><input type="submit" value="Pay" style="background-color: blue; width: 100%; color: white; height: 30px; margin: 14px;"></td>
</tr>
</table>
</form>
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
