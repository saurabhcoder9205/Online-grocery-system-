<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr">
<head>
<title>Online Grocery Shopping</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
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

<div style="padding-left: 200px; padding-right: 200px; padding-top: 10px; padding-bottom: 20px">
<h1>General FAQs</h1><br/>
<h3>What kind of products do you sell?</h3>
<p>You can choose from over 5,000 products spread across various categories such as grocery, fruits & vegetables, beverages, personal care products, baby care products, pet products and much more.</p>
<h3>Do you deliver to my location?</h3>
<p>We deliver in select localities across the cities we are present in. You can edit your location settings to check if we deliver in your area.</p>
<h3>Can I track the status of my order?</h3>
<p>Yes, you can track the status of your order under the My Orders section.</p><br/>
<h1>Order Placement-related FAQs</h1>
<h3>Is it safe to use my debit/credit card to shop on BeMyShopper?</h3>
<p>Yes, it is. All transactions on BeMyShopper are completed via secure payment gateways (Citrus, PayU) which are PCI and DSS compliant. We do not store your card details at any given time.</p>
<h3>I’m trying to place an order today but it is getting scheduled for the next day. What can I
do?</h3>
<p>Depending on store timings and store capacities, your order may be scheduled for a different day.</p>
<h3>Can I schedule an order as per my convenience?</h3>
<p>Sure. At the checkout page, you can select a delivery slot of your choice, as per slot availability.</p><br/>
<h1>Delivery-related FAQs</h1>
<h3>What are your delivery timings?</h3>
<p>In some locations, our deliveries begin from 6 AM and the last delivery is completed by 11 PM.</p>
<h3>Can I change the delivery address of my order?</h3>
<p>At this time, we do not offer this option. You can, however, cancel your order and reorder from a different locality.</p>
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
