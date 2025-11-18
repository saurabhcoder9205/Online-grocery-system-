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
<div class="wrapper">
<div class="title">Edit Order Status</div>
 
<form action="editOrderCode.jsp">
<div class="field">
<input type="text" name="txtorderno" required>
<label>Enter Order No</label>
</div>
<div class="field">
<input type="text" name="txtprnm" required>
<label>Enter Product Name</label>
</div>
<div class="field">
<select name="status" style="height: 100%; width: 100%; outline: none; font-size: 17px; padding-left: 20px; border: 1px solid lightgrey; border-radius: 25px; transition: all 0.3s ease;">
<option value="Confirmed">Confirmed</option>
<option value="Pending">Pending</option>
<option value="Delivered">Delivered</option>
<option value="Shipped">Shipped</option>
</select>
</div>
<div class="field">
<input type="submit" value="Submit">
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
<p>Edit Order</p>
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
