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
<div class="dropdown" style="padding-left: 3px">
<button class="btn btn-info dropdown-toggle" type="button" id="dropdownMenuButton1" data-bs-toggle="dropdown" aria-expanded="false">
ORDER
</button>
<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
<li><a class="dropdown-item" href="TrackOrder.jsp">Track Order</a></li>
<li><a class="dropdown-item" href="cancelorder.jsp">Cancel Order</a></li>
<li><a class="dropdown-item" href="returnorder.jsp">Return Order</a></li>
</ul>
</div>
</div>

<h1 style="text-align: center; text-decoration: underline">Bath & Body</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="lifebuoy.jpg" alt="handwash" style="height: 120px;">
</div>
<div class="title">
<h6>Lifebuoy Total 10 Hand Wash (Refill)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;99</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;119</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 750 ml</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=237&pnm=Lifebuoy Total 10 Hand Wash (Refill)&pr=99&des=Available in: 750 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="dettol.jpg" alt="soap" style="height: 120px;">
</div>
<div class="title">
<h6>Dettol Bathing Original Soap - Pack of 5</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;226</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;275</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 5x125 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=238&pnm=Dettol Bathing Original Soap - Pack of 5&pr=226&des=Available in: 5x125 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="sanitizer.jpg" alt="sanitizer" style="height: 120px;">
</div>
<div class="title">
<h6>Dettol Instant Hand Sanitizer (Bottle)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;30</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;35</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 60 ml</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=239&pnm=Dettol Instant Hand Sanitizer (Bottle)&pr=30&des=Available in: 60 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="showergel.jpg" alt="showergel" style="height: 120px;">
</div>
<div class="title">
<h6>Nivea Lemon & Oil Shower Gel</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;150</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;199</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 250 ml</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=240&pnm=Nivea Lemon & Oil Shower Gel&pr=150&des=Available in: 250 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>
<h1 style="text-align: center; text-decoration: underline">Hair Care</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="shampoo.jpg" alt="shampoo" style="height: 120px;">
</div>
<div class="title">
<h6>Dove Intense Repair Shampoo</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;430</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;780</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 l</p>
 
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=241&pnm=Dove Intense Repair Shampoo&pr=430&des=Available in: 1 l&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="hairoil.jpg" alt="hairoil" style="height: 120px;">
</div>
<div class="title">
<h6>Bajaj Almond Drops Hair Oil</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;250</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;290</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 500 ml</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=242&pnm=Bajaj Almond Drops Hair Oil&pr=250&des=Available in: 500 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="conditioner.jpg" alt="conditioner" style="height: 120px;">
</div>
<div class="title">
<h6>Dove Daily Shine Conditioner</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;238</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;340</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 340 ml</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=243&pnm=Dove Daily Shine Conditioner&pr=238&des=Available in: 340 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="haircolour.jpg" alt="haircolour" style="height: 120px;">
</div>
<div class="title">
<h6>Indica Easy Natural Black Hair Colour</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;40</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;50</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 25 ml</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=244&pnm=Indica Easy Natural Black Hair Colour&pr=40&des=Available in: 25 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>
<h1 style="text-align: center; text-decoration: underline">Skin & Oral Care</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="bodylotion.jpg" alt="bodylotion" style="height: 120px;">
</div>
<div class="title">
<h6>Nivea Aloe Hydration Body Lotion</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;318</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;425</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 400 ml</p>
 
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=245&pnm=Nivea Aloe Hydration Body Lotion&pr=318&des=Available in: 400 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="facecream.jpg" alt="facecream" style="height: 120px;">
</div>
<div class="title">
<h6>Nivea Blue Face Cream</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;158</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;175</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 100 ml</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=246&pnm=Nivea Blue Face Cream&pr=158&des=Available in: 100 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="colgate.jpg" alt="colgate" style="height: 120px;">
</div>
<div class="title">
<h6>Colgate Swarna Vedshakti Toothpaste</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;95</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;100</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 200 g</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=247&pnm=Colgate Swarna Vedshakti Toothpaste&pr=95&des=Available in: 200 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="brush.jpg" alt="brush" style="height: 120px;">
</div>
<div class="title">
<h6>Oral-B Cavity Defense Tooth Brush (Soft)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;105</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;110</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 6 unit</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=248&pnm=Oral-B Cavity Defense Tooth Brush (Soft)&pr=105&des=Available in: 6 unit&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>
<h1 style="text-align: center; text-decoration: underline">Face Care & Fragrances</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="facewash.jpg" alt="facewash" style="height: 120px;">
</div>
<div class="title">
<h6>Garnier Men Acno Fight Face Wash</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;90</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;99</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 50 g</p>
 
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=249&pnm=Garnier Men Acno Fight Face Wash&pr=90&des=Available in: 50 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="n95mask.jpg" alt="mask" style="height: 120px;">
</div>
<div class="title">
<h6>N95 Assorted Mask</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;150</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;249</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 unit</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=250&pnm=N95 Assorted Mask&pr=150&des=Available in: 1 unit&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="mendeodorant.jpg" alt="mendeodorant" style="height: 120px;">
</div>
<div class="title">
<h6>Engage Mate Men's Deodorant</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;147</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;195</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 150 ml</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=251&pnm=Engage Mate Men Deodorant&pr=147&des=Available in: 150 ml&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="womendeodorant.jpg" alt="womendeodorant" style="height: 120px;">
</div>
<div class="title">
<h6>Fogg Paradise Women's Deodorant</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;229</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;230</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 150 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=252&pnm=Fogg Paradise Women Deodorant&pr=229&des=Available in: 150 g&qty=1'">ADD TO CART</button>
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
