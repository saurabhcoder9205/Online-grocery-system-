<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
<link rel="stylesheet" href="index.css">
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

<section>
<div id="carouselExampleCaptions" class="carousel slide" data-bs-ride="carousel">
<div class="carousel-indicators">
<button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="0" class="active" aria-label="Slide 1"></button>
<button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="1" aria-label="Slide 2"></button>
<button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="2" aria-label="Slide 3"></button>
</div>
<div class="carousel-inner">
<div class="carousel-item active">
<img src="carsouel1.jpg" class="tales" alt="pic1">
<div class="carousel-caption d-none d-md-block">
<h3 style="color:yellow">Safety bhi, Saving bhi.</h3>
<p style="color:orangered">FLAT Rs.100 cashback on first 2 orders <span style="color:blue">Code: NEW100</span></p>
</div>
</div>
<div class="carousel-item">
<img src="carsouel2.jpg" class="tales" alt="...">
<div class="carousel-caption d-none d-md-block">
<h3 style="color:yellow">Safety bhi, Saving bhi.</h3>
<p style="color:orangered">FLAT Rs.100 cashback on first 2 orders <span style="color:blue">Code: NEW100</span></p>
</div>
</div>
<div class="carousel-item">
<img src="carsouel3.jpg" class="tales" alt="...">
 
<div class="carousel-caption d-none d-md-block">
<h3 style="color:yellow">Safety bhi, Saving bhi.</h3>
<p style="color:orangered">FLAT Rs.100 cashback on first 2 orders <span style="color:blue">Code: NEW100</span></p>
</div>
</div>
</div>
<button class="carousel-control-prev" type="button" data-bs- target="#carouselExampleCaptions" data-bs-slide="prev">
<span class="carousel-control-prev-icon" aria-hidden="true"></span>
<span class="visually-hidden">Previous</span>
</button>
<button class="carousel-control-next" type="button" data-bs- target="#carouselExampleCaptions" data-bs-slide="next">
<span class="carousel-control-next-icon" aria-hidden="true"></span>
<span class="visually-hidden">Next</span>
</button>
</div>
</section>
<br />
<br />
<div class="container center">
<div class="row">
<div class="col-lg-3">
<img class="img-circle" src="staple.jpg" alt="thumb01" width="140" height="140" />
<h2>Your Daily Staples</h2>
<p>Pulses, Atta & Other Flours, Rice & Other Grains, Dry Fruits & Nuts, Edible Oils, Ghee & Vanaspati, Spices, Salt & Sugar, Organic Staples, Grocery Best Offers, Pesticide-Free Staples</p>
<p><a class="btn btn-dark" href="login.jsp" role="button">View &raquo;</a></p>
</div>
<div class="col-lg-3">
<img class="img-circle" src="Snack.jpg" alt="thumb02" width="140" height="140" />
<h2>Snack & Drinks Store</h2>
<p>Chocolates, Biscuits & Cookies, Namkeen & Snacks, Chips & Crisps, Sweets, New Launches, Biscuits & Chocolates Offers, Confectionery</p>
<p><a class="btn btn-dark" href="login.jsp" role="button">View &raquo;</a></p>
</div>
<div class="col-lg-3">
<img class="img-circle" src="cleaing.jpg" alt="thumb01" width="140" height="140" />
<h2>Cleaning & Household</h2>
<p>Disinfectants, Household Best Offers, Laundry Detergents, Cleaners, Dishwashers, Liquid Detergents, Repellents, Tissues & Disposables, Pooja Needs, Home & Car Fresheners, Shoe Care, Cleaning Tools & Brushes</p>
<p><a class="btn btn-dark" href="login.jsp" role="button">View &raquo;</a></p>
</div>
<div class="col-lg-3">
<img class="img-circle" src="beauty.jpg" alt="thumb01" width="140" height="140" />
<h2>Beauty & Hygiene</h2>
 
<p>New Launches, Health And Wellness, Bath & Body, Hair Care, Skin Care, Oral Care, Men's Grooming, Face Care, Women's Grooming, Fragrances, Cosmetics</p>
<p><a class="btn btn-dark" href="login.jsp" role="button">View &raquo;</a></p>
</div>
</div>
</div>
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
 
