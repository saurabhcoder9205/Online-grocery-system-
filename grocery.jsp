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

<h1 style="text-align: center; text-decoration: underline">Atta</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="aashirvaad.jpg" alt="atta" style="height: 120px;">
</div>
<div class="title">
<h6>Aashirvaad Shudh Chakki Wheat Atta</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;311</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;375</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 10 kg</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=201&pnm=Aashirvaad Shudh Chakki Wheat Atta&pr=311&des=Available in: 10 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="chakki.jpg" alt="atta" style="height: 120px;">
</div>
<div class="title">
<h6>Chakki Atta</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;255</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;330</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 10 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=202&pnm=Chakki Atta&pr=255&des=Available in: 10 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="naturefresh.jpg" alt="atta" style="height: 120px;">
</div>
<div class="title">
<h6>Nature Fresh Sampoorna Chakki Atta</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;170</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;193</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 5 kg</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=203&pnm=Nature Fresh Sampoorna Chakki Atta&pr=170&des=Available in: 5 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="tattva.jpg" alt="atta" style="height: 120px;">
</div>
<div class="title">
<h6>Organic Tattva Wheat Organic Atta</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;199</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;300</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 5 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=204&pnm=Organic Tattva Wheat Organic Atta&pr=199&des=Available in: 5 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>
<h1 style="text-align: center; text-decoration: underline">Besan & Sooji/Rava</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="rajdhanibesan.jpg" alt="besan" style="height: 120px;">
</div>
<div class="title">
<h6>Rajdhani Besan</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;102</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;149</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
 
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=205&pnm=Rajdhani Besan&pr=102&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="fortunebesan.jpg" alt="besan" style="height: 120px;">
</div>
<div class="title">
<h6>Fortune Besan</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;48</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;60</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 500 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=206&pnm=Fortune Besan&pr=48&des=Available in: 500 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="rajdhanisooji.jpg" alt="sooji" style="height: 120px;">
</div>
<div class="title">
<h6>Rajdhani Sooji/Rava</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;32</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;39</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 500 g</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=207&pnm=Rajdhani Sooji/Rava&pr=32&des=Available in: 500 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="rajdhanisooji.jpg" alt="sooji" style="height: 120px;">
</div>
<div class="title">
<h6>Rajdhani Sooji/Rava</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;61</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;76</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=208&pnm=Rajdhani Sooji/Rava&pr=61&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<h1 style="text-align: center; text-decoration: underline">Pulses</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="arhar.jpg" alt="dal" style="height: 120px;">
</div>
<div class="title">
<h6>Basic Arhar Dal/Toor Dal</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;107</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;140</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=209&pnm=Basic Arhar Dal/Toor Dal&pr=107&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="rajma.jpg" alt="rajma" style="height: 120px;">
</div>
<div class="title">
<h6>Rajma Chitra</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;105</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;230</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=210&pnm=Rajma Chitra&pr=105&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="moongdal.jpg" alt="dal" style="height: 120px;">
</div>
<div class="title">
<h6>Basic Moong Dal (Dhuli)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;108</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;180</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=211&pnm=Basic Moong Dal (Dhuli)&pr=108&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="moongdalchilka.jpg" alt="dal" style="height: 120px;">
</div>
<div class="title">
<h6>Organic Split Moong Dal (Chilka)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;61</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;76</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 500 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=212&pnm=Organic Split Moong Dal (Chilka)&pr=61&des=Available in: 500 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div
<!--cards -->
<div class="card">
<div class="image">
<img src="uraddal.jpg" alt="dal" style="height: 120px;">
</div>
<div class="title">
<h6>Split White Urad Dal (Dhuli)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;130</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;250</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=213&pnm=Split White Urad Dal (Dhuli)&pr=130&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="basicchanadal.jpg" alt="dal" style="height: 120px;">
</div>
<div class="title">
<h6>Basic Chana Dal</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;71</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;120</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=214&pnm=Basic Chana Dal&pr=71&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="kalachana.jpg" alt="chana" style="height: 120px;">
</div>
<div class="title">
<h6>Tata Sampann Unpolished Kala Chana</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;104</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;125</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=215&pnm=Tata Sampann Unpolished Kala Chana&pr=104&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="masoor.jpg" alt="dal" style="height: 120px;">
</div>
<div class="title">
<h6>Red Malka Masoor</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;100</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;150</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=216&pnm=Red Malka Masoor&pr=100&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>
<h1 style="text-align: center; text-decoration: underline">Edible Oils, Ghee & Vanaspati</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="mustardoil.jpg" alt="mustardoil" style="height: 120px;">
</div>
<div class="title">
<h6>Dhara Mustard Oil (Bottle)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;166</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;205</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 l</p>
 
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=217&pnm=Dhara Mustard Oil (Bottle)&pr=166&des=Available in: 1 l&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="ghee.jpg" alt="ghee" style="height: 120px;">
</div>
<div class="title">
<h6>Patanjali Cow Ghee (Carton)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;565</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;600</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 l</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=218&pnm=Patanjali Cow Ghee (Carton)&pr=565&des=Available in: 1 l&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="vanaspati.jpg" alt="vanaspati" style="height: 120px;">
</div>
<div class="title">
<h6>Rath Vanaspati</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;166</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;185</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 l</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=219&pnm=Rath Vanaspati&pr=166&des=Available in: 1 l&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="sunfloweroil.jpg" alt="oil" style="height: 120px;">
</div>
<div class="title">
<h6>Sweekar Refined Sunflower Oil (Pouch)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;198</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;220</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 l</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=220&pnm=Sweekar Refined Sunflower Oil (Pouch)&pr=198&des=Available in: 1 l&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>
<h1 style="text-align: center; text-decoration: underline">Dry Fruits & Nuts</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="almonds.jpg" alt="almonds" style="height: 120px;">
</div>
<div class="title">
<h6>Family Farm Almonds</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;284</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;592</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 500 g</p>
 
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=221&pnm=Family Farm Almonds&pr=284&des=Available in: 500 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="cashews.jpg" alt="cashews" style="height: 120px;">
</div>
<div class="title">
<h6>Family Farm Cashews</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;349</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;750</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 500 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=222&pnm=Family Farm Cashews&pr=349&des=Available in: 500 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="seeds.jpg" alt="seeds" style="height: 120px;">
</div>
<div class="title">
<h6>Organic Tattva Flax Seeds</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;23</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;35</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 100 g</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=223&pnm=Organic Tattva Flax Seeds&pr=23&des=Available in: 100 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="peanuts.jpg" alt="peanuts" style="height: 120px;">
</div>
<div class="title">
<h6>24 Mantra Organic Peanuts</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;124</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;125</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 500 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=224&pnm=24 Mantra Organic Peanuts&pr=124&des=Available in: 500 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>
<h1 style="text-align: center; text-decoration: underline">Rice, Salt & Sugar</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="rice.jpg" alt="rice" style="height: 120px;">
</div>
<div class="title">
<h6>India Gate Feast Rozzana Basmati Rice</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;339</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;400</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 5 kg</p>
 
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=225&pnm=India Gate Feast Rozzana Basmati Rice&pr=339&des=Available in: 5 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="rice.jpg" alt="rice" style="height: 120px;">
</div>
<div class="title">
<h6>India Gate Broken Mogra Basmati Rice</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;499</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;590</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 10 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=226&pnm=India Gate Broken Mogra Basmati Rice&pr=499&des=Available in: 10 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="salt.jpg" alt="salt" style="height: 120px;">
</div>
<div class="title">
<h6>Tata Salt</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;18</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;21</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=227&pnm=Tata Salt&pr=18&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="sugar.jpg" alt="sugar" style="height: 120px;">
</div>
<div class="title">
<h6>Fortune Sugar (Pouch)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;45</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;60</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 1 kg</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=228&pnm=Fortune Sugar (Pouch)&pr=45&des=Available in: 1 kg&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
</div>
<h1 style="text-align: center; text-decoration: underline">Spices</h1>
<div class="main">
<!--cards -->
<div class="card">
<div class="image">
<img src="jeera.jpg" alt="jeera" style="height: 120px;">
</div>
<div class="title">
<h6>Catch Cumin Seeds/Jeera</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;45</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;50</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 100 g</p>
 
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=229&pnm=Catch Cumin Seeds/Jeera&pr=45&des=Available in: 100 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="hing.jpg" alt="hing" style="height: 120px;">
</div>
<div class="title">
<h6>Everest Compounded Hing Powder</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;70</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;75</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 50 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=230&pnm=Everest Compounded Hing Powder&pr=70&des=Available in: 50 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="dhania.jpg" alt="dhania" style="height: 120px;">
</div>
<div class="title">
<h6>Catch Coriander Powder/Dhania</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;43</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;57</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 200 g</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=231&pnm=Catch Coriander Powder/Dhania&pr=43&des=Available in: 200 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="chilli.jpg" alt="chilli" style="height: 120px;">
</div>
<div class="title">
<h6>Catch Red Chilli Powder</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;62</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;90</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 200 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=232&pnm=Catch Red Chilli Powder&pr=62&des=Available in: 200 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div
<!--cards -->
<div class="card">
<div class="image">
<img src="garammasla.jpg" alt="garam masala" style="height: 120px;">
</div>
<div class="title">
<h6>MDH Garam Masala</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;78</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;80</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 100 g</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=233&pnm=MDH Garam Masala&pr=78&des=Available in: 100 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="haldi.jpg" alt="haldi" style="height: 120px;">
</div>
<div class="title">
<h6>Catch Turmeric Powder/Haldi</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;42</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;56</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 200 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=234&pnm=Catch Turmeric Powder/Haldi&pr=42&des=Available in: 200 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="chatmasala.jpg" alt="chatmasala" style="height: 120px;">
</div>
<div class="title">
<h6>MDH Chunky Chat Masala</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;65</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;70</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 100 g</p>
<div class="des">
 
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=235&pnm=MDH Chunky Chat Masala&pr=65&des=Available in: 100 g&qty=1'">ADD TO CART</button>
<button type="button" class="btn btn-primary" style="width: 100%; margin-top: 2px;" onclick="window.location.href='payment.jsp'">BUY NOW</button>
</div>
</div>
<!--cards -->
<div class="card">
<div class="image">
<img src="sabzimasala.jpg" alt="sabzimasala" style="height: 120px;">
</div>
<div class="title">
<h6>Catch Sabzi Masala (Carton)</h6>
</div>
<!-- Price -->
<h6 class="mb-0" style="text-align: center">
<span class="text-danger mr-1">&#8377;50</span>
<span class="text-grey" style="text-decoration: line-through">&#8377;54</span>
</h6>
<!-- Price -->
<p style="text-align: center;">Available in: 100 g</p>
<div class="des">
<button type="button" class="btn btn-success" style="width: 100%; margin-top: 2px;" onclick="window.location.href='cart.jsp?pid=236&pnm=Catch Sabzi Masala (Carton)&pr=50&des=Available in: 100 g&qty=1'">ADD TO CART</button>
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
