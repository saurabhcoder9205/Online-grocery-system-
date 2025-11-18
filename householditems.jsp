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

<h1 style="text-align: center; text-decoration: underline">Disinfectants & Laundry Detergents</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="gasspray.jpg" alt="disinfectants" style="height: 120px;">
</div>
<div class="title">
<h6>Lifebuoy Germ Kill No Gas Spray (Bottle)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;199</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;200</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 200 ml</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=253&pnm=Lifebuoy Germ Kill No Gas Spray (Bottle)&pr=199&des=Available in: 200 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
 
<img src="detergent.jpg" alt="detergent" style="height: 120px;">
</div>
<div class="title">
<h6>Ariel Complete Detergent Powder</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;540</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;1160</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 4 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=254&pnm=Ariel Complete Detergent Powder&pr=540&des=Available in: 4 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="liquidDetergent.jpg" alt="liquidDetergent" style="height: 120px;">
</div>
<div class="title">
<h6>Ezee Liquid Detergent</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;167</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;175</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=255&pnm=Ezee Liquid Detergent&pr=167&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="detergentBar.jpg" alt="detergentBar" style="height: 120px;">
</div>
 
<div class="title">
<h6>Rin Detergent Bar</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;58</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;64</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 4x250 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=256&pnm=Rin Detergent Bar&pr=58&des=Available in: 4x250 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>

<h1 style="text-align: center; text-decoration: underline">Cleaners & Dishwashers</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="toiletcleaner.jpg" alt="toiletCleaner" style="height: 120px;">
</div>
<div class="title">
<h6>Harpic Power Plus Orignal Toilet Cleaner</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;89</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;100</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 500 ml</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=257&pnm=Harpic Power Plus Orignal Toilet Cleaner&pr=89&des=Available in: 500 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
 
<img src="liquidPhenyl.jpg" alt="liquidPhenyl" style="height: 120px;">
</div>
<div class="title">
<h6>SaveMore Liquid Phenyl (Bottle)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;37</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;64</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 l</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=258&pnm=SaveMore Liquid Phenyl (Bottle)&pr=37&des=Available in: 1 l&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="dishwashgel.jpg" alt="dishwashGel" style="height: 120px;">
</div>
<div class="title">
<h6>Vim Lemon Dishwash Gel (Bottle)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;109</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;160</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 750 ml</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=259&pnm=Vim Lemon Dishwash Gel (Bottle)&pr=109&des=Available in: 750 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="dishwashBar.jpg" alt="dishwashBar" style="height: 120px;">
</div>
 
<div class="title">
<h6>Vim Lemon Dishwash Bar</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;22</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;25</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 300 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=260&pnm=Vim Lemon Dishwash Bar&pr=22&des=Available in: 300 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>

<h1 style="text-align: center; text-decoration: underline">Pooja Needs, Cleaning Tools & Brushes</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="incenseSticks.jpg" alt="incenseSticks" style="height: 120px;">
</div>
<div class="title">
<h6>Mangaldeep Sandal Incense Sticks</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;50</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;60</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 85 units</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=261&pnm=Mangaldeep Sandal Incense Sticks&pr=50&des=Available in: 85 units&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
 
<div class="image">
<img src="gangajal.jpg" alt="gangajal" style="height: 120px;">
</div>
<div class="title">
<h6>EKUM Gangajal</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;33</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;51</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 750 ml</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=262&pnm=EKUM Gangajal&pr=33&des=Available in: 750 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="broom.jpg" alt="broom" style="height: 120px;">
</div>
<div class="title">
<h6>Grass & Plastic Broom (Brown & Pink)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;167</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;185</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 unit</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=263&pnm=Grass-Plastic Broom&pr=167&des=Available in: 1 unit&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="dustbin.jpg" alt="dustbin" style="height: 120px;">
 
</div>
<div class="title">
<h6>Round Mini Plastic Dustbin</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;139</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;285</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 unit</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=264&pnm=Round Mini Plastic Dustbin&pr=139&des=Available in: 1 unit&qty=1'">ADD TO CART</button>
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
