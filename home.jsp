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
<td style="color: crimson; text-transform: uppercase; font-weight: bold"><%
if(session.getAttribute("cnm")==null) response.sendRedirect("login.jsp"); else
 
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
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="grocery.jpg" alt="grocery" style="height: 120px;">
</div>
<div class="title">
<h1>Grocery & Staples</h1>
</div>
<div class="des">
<p class="card-text">Pulses, Atta & Other Flours, Rice & Other Grains, Dry Fruits & Nuts, Edible Oils, Ghee & Vanaspati, Spices, Salt & Sugar, Organic Staples, Grocery Best Offers, Pesticide- Free Staples</p>
<a href="grocery.jsp" class="btn btn-primary">View More...</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
 
<img src="personal.jpg" alt="personal care" style="height: 140px;">
</div>
<div class="title">
<h1>Personal Care</h1>
</div>
<div class="des">
<p class="card-text">New Launches, Health And Wellness, Bath & Body, Hair Care, Skin Care, Oral Care, Men's Grooming, Face Care, Women's Grooming, Fragrances, Cosmetics</p>
<a href="personalcare.jsp" class="btn btn-primary">View More...</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="cleaing.jpg" alt="Household Itmes" style="height: 100px;">
</div>
<div class="title">
<h1>Household Items</h1>
</div>
<div class="des">
<p class="card-text">Disinfectants, Household Best Offers, Laundry Detergents, Cleaners, Dishwashers, Liquid Detergents, Repellents, Tissues & Disposables, Pooja Needs, Home & Car Fresheners, Shoe Care, Cleaning Tools & Brushes</p>
<a href="hosueholditems.jsp" class="btn btn-primary">View More...</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="Snack.jpg" alt="snacks" style="height: 110px;">
</div>
<div class="title">
<h1>Biscuits, Snacks & Chocolates</h1>
</div>
<div class="des">
<p class="card-text">Chocolates, Biscuits & Cookies, Namkeen & Snacks, Chips & Crisps, Sweets, New Launches, Biscuits & Chocolates Offers, Confectionery</p>
<a href="snacks.jsp" class="btn btn-primary">View More...</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="beverages.jpg" alt="beverages">
</div>
<div class="title">
<h1>Beverages</h1>
</div>
 
<div class="des">
<p class="card-text">New Launches, Best Offers, Cold Drinks, Juices & Drinks, Tea & Coffee, Health & Energy Drinks, Water & Soda, Super Combos, Milk Drinks</p>
<a href="beverages.jsp" class="btn btn-primary">View More...</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="noodles.jpg" alt="instant food" height="110px">
</div>
<div class="title">
<h1>Noodles, Sauces & Instant Food</h1>
</div>
<div class="des">
<p class="card-text">New Launches, Noodles & Sauces Best Offers, Noodles & Vermicelli, Sauces & Ketchups, Jams & Spreads, Pasta & Soups, Ready Made Meals & Mixes, Pickles & Chutneys, Canned & Frozen Food, Baking & Dessert Items, Honey & Chyawanprash</p>
<a href="instant.jsp" class="btn btn-primary">View More...</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="petcare.jpg" alt="pet care" height="220px">
</div>
<div class="title">
<h1>Pet Care</h1>
</div>
<div class="des">
<p class="card-text">Dog Supplies, Cat Supplies</p>
<a href="petcare.jsp" class="btn btn-primary">View More...</a>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="babycare.jpg" alt="baby care" height="180px">
</div>
<div class="title">
<h1>Baby Care</h1>
</div>
<div class="des">
<p class="card-text">Baby Food, Diapers & Wipes, Baby Skin & Hair Care, Baby Accessories & More, Mothers & Maternity</p>
<a href="babycare.jsp" class="btn btn-primary">View More...</a>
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

