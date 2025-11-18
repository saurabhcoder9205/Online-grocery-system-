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
<br />

<h1 style="text-align: center; text-decoration: underline; padding-bottom: 20px;">ADMIN</h1>
<div class="main">
 
<!--cards -->
<div class="card">
<div class="image">
<img src="addproduct.jpg" alt="cart" style="height: 120px;">
</div>
<div class="title">
<h1>Add Products</h1>
</div>
<div class="des">
<p class="card-text">Add Your Products Here.</p>
<a href="addproduct.jsp" class="btn btn-primary" style="width: 100%; margin-top: 2px;">ADD</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="search.jpg" alt="search" style="height: 120px;">
</div>
<div class="title">
<h1>Search Payment</h1>
</div>
<div class="des">
<p class="card-text">Check Your Payment Details.</p>
<a href="searchPayment.jsp" class="btn btn-success" style="width: 100%; margin-top: 2px;">SEARCH</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="edit.jpg" alt="edit" style="height: 120px;">
</div>
<div class="title">
<h1>Edit Order</h1>
</div>
<div class="des">
<p class="card-text">Edit Order Status</p>
<a href="editOrder.jsp" class="btn btn-secondary" style="width: 100%; margin-top: 2px;">EDIT</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="customer.jpg" alt="customer" style="height: 120px;">
</div>
<div class="title">
 
<h1>Search Customer</h1>
</div>
<div class="des">
<p class="card-text">Search Customer Information</p>
<a href="searchCustomer.jsp" class="btn btn-success" style="width: 100%; margin-top: 2px;">SEARCH</a>
</div>
</div>
</div>

<br />
<section class="" style="padding-top: 25px">
<!-- Footer -->
<footer class="text-center text-white" style="background-color: #0a4275;">
<!-- Grid container -->
<div class="container1 p-4 pb-0">
<!-- Section: CTA -->
<section class="">
<p>Admin Home</p>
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
