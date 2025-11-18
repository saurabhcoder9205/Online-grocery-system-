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

<h1 style="text-align: center; text-decoration: underline">Chocolates & Confectionery</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="chocolate.jpg" alt="chocolates" style="height: 120px;">
</div>
<div class="title">
<h6>Cadbury Dairy Milk Silk Chocolate</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;136</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;160</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 150 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=265&pnm=Cadbury Dairy Milk Silk Chocolate&pr=136&des=Available in: 150 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="candy.jpg" alt="candy" style="height: 120px;">
 
</div>
<div class="title">
<h6>Alpenliebe Gold Caramel Candy</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;80</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;100</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 100 units</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=266&pnm=Alpenliebe Gold Caramel Candy&pr=80&des=Available in: 100 units&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="sugarfreeCandy.jpg" alt="candy" style="height: 120px;">
</div>
<div class="title">
<h6>Center Fresh Sugarfree Peppermint Candy</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;8</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;10</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 4.5 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=267&pnm=Center Fresh Sugarfree Peppermint Candy&pr=8&des=Available in: 4.5 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="freshener.jpg" alt="freshener" style="height: 120px;">
</div>
<div class="title">
 
<h6>Chandan Mint Saunf Mouth Freshener</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;42</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;50</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 100 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=268&pnm=Chandan Mint Saunf Mouth Freshener&pr=42&des=Available in: 100 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>

<h1 style="text-align: center; text-decoration: underline">Namkeen & Snacks</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="namkeen.jpg" alt="namkeen" style="height: 120px;">
</div>
<div class="title">
<h6>Bikano Bikaneri Bhujia Namkeen</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;185</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;297</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=269&pnm=Bikano Bikaneri Bhujia Namkeen&pr=185&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="mixturenamkeen.jpg" alt="namkeen1" style="height: 120px;">
 
</div>
<div class="title">
<h6>Bikano Shahi Mixture Namkeen</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;195</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;272</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=270&pnm=Bikano Shahi Mixture Namkeen&pr=195&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="papad.jpg" alt="papad" style="height: 120px;">
</div>
<div class="title">
<h6>Lijjat Moong Papad</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;50</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;60</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 200 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=271&pnm=Lijjat Moong Papad&pr=50&des=Available in: 200 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="cereal.jpg" alt="cereal" style="height: 120px;">
</div>
<div class="title">
 
<h6>Timios Crunchies Breakfast Cereal</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;150</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;160</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 300 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=272&pnm=Timios Crunchies Breakfast Cereal&pr=150&des=Available in: 300 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>

<h1 style="text-align: center; text-decoration: underline">Biscuits & Cookies</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="biscuit.jpg" alt="biscuit" style="height: 120px;">
</div>
<div class="title">
<h6>Cadbury Bournvita Biscuit (Pouch)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;65</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;99</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 4x100 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=273&pnm=Cadbury Bournvita Biscuit (Pouch)&pr=65&des=Available in: 4x100 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="digestivebiscuit.jpg" alt="biscuit" style="height: 120px;">
 
</div>
<div class="title">
<h6>McVitie's Digestive Biscuit</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;154</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;169</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=274&pnm=McVities Digestive Biscuit&pr=154&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="chocoPie.jpg" alt="chocopie" style="height: 120px;">
</div>
<div class="title">
<h6>Lotte 12 units Choco Pie</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;95</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;140</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 336 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=275&pnm=Lotte 12 units Choco Pie&pr=95&des=Available in: 336 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="doodhBiscuit.jpg" alt="biscuit" style="height: 120px;">
</div>
<div class="title">
 
<h6>Patanjali Doodh Biscuit</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;10</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;12</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 300 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=276&pnm=Patanjali Doodh Biscuit&pr=10&des=Available in: 300 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>

<h1 style="text-align: center; text-decoration: underline">Chips & Crisps</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="chips.jpg" alt="chips" style="height: 120px;">
</div>
<div class="title">
<h6>Uncle Chipps Spicy Treat Chips</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;20</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;25</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 55 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=277&pnm=Uncle Chipps Spicy Treat Chips&pr=20&des=Available in: 55 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="crisps.jpg" alt="crisps" style="height: 120px;">
 
</div>
<div class="title">
<h6>Too Yumm Karare Munchy Masala Crisps</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;20</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;25</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 75 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=278&pnm=Too Yumm Karare Munchy Masala Crisps&pr=20&des=Available in: 75 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="nachos.jpg" alt="nachos" style="height: 120px;">
</div>
<div class="title">
<h6>Cornitos Cheese & Herbs Nachos</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;32</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;35</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 60 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=279&pnm=Cornitos Cheese-Herbs Nachos&pr=32&des=Available in: 60 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="popcorn.jpg" alt="popcorn" style="height: 120px;">
</div>
<div class="title">
 
<h6>Instant Natural Popcorn (Pouch)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;27</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;30</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 90 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=280&pnm=Instant Natural Popcorn (Pouch)&pr=27&des=Available in: 90 g&qty=1'">ADD TO CART</button>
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
