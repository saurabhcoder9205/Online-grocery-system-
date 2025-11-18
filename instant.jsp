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
<li><a href="TrackOrder.jsp">TrackOrder</a></li>
<li><a href="contact.jsp">Contact</a></li>
<li><a href="feedback.jsp">Feedback</a></li>
<li><a href="FAQ.jsp">FAQ's</a></li>
<li><a href="viewcart.jsp">ViewCart</a></li>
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

<h1 style="text-align: center; text-decoration: underline">Noodles, Pasta, Soups & Ketchups</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="maggie.jpg" alt="maggie" style="height: 120px;">
</div>
<div class="title">
<h6>Maggi Vegetable Atta Noodles</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;86</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;95</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 290 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=289&pnm=Maggi Vegetable Atta Noodles&pr=86&des=Available in: 290 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
 
<img src="ketchup.jpg" alt="ketchup" style="height: 120px;">
</div>
<div class="title">
<h6>Maggi Rich Tomato Ketchup</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;150</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;160</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=290&pnm=Maggi Rich Tomato Ketchup&pr=150&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="pasta.jpg" alt="pasta" style="height: 120px;">
</div>
<div class="title">
<h6>Sunfeast Masala Instant Pasta</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;25</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;30</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 65 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=291&pnm=Sunfeast Masala Instant Pasta&pr=25&des=Available in: 65 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="soup.jpg" alt="soup" style="height: 120px;">
</div>
 
<div class="title">
<h6>Knorr Thick Tomato Soup</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;50</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;55</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 53 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=292&pnm=Knorr Thick Tomato Soup&pr=50&des=Available in: 53 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>

<h1 style="text-align: center; text-decoration: underline">Pickles, Chutneys, Honey & Chyawanprash</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="pickle.jpg" alt="pickle" style="height: 120px;">
</div>
<div class="title">
<h6>Mother's Recipe Mixed Pickle</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;159</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;199</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=293&pnm=Mothers Recipe Mixed Pickle&pr=159&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
 
<div class="image">
<img src="Chutney.jpg" alt="Chutney" style="height: 120px;">
</div>
<div class="title">
<h6>Ching's Secret Schezwan Chutney</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;68</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;80</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 250 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=294&pnm=Chings Secret Schezwan Chutney&pr=68&des=Available in: 250 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="Chyawanprash.jpg" alt="Chyawanprash" style="height: 120px;">
</div>
<div class="title">
<h6>Patanjali Chyawanprash</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;190</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;200</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=295&pnm=Patanjali Chyawanprash&pr=190&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="honey.jpg" alt="honey" style="height: 120px;">
 
</div>
<div class="title">
<h6>Patanjali Honey</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;315</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;355</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=296&pnm=Patanjali Honey&pr=315&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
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
