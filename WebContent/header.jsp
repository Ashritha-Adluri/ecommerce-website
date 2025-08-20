<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="service.impl.*, service.*"%>

<!DOCTYPE html>
<html>
<head>
<title>Logout Header</title>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/css/bootstrap.min.css">
<link rel="stylesheet" href="css/changes.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.1/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.0/js/bootstrap.min.js"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
</head>
<body style="background-color: #E6F9E6;">

<%
	
	String userType = (String) session.getAttribute("usertype");
	if (userType == null) { 
	%>
	
	<div class="container-fluid text-center"
		style="margin-top: 45px; background-color: LavenderBlush; color: red; padding: 5px;">
		<h2>SHOP YOUR STYLE</h2>
		
		
		<p align="center"
			style="color: blue; font-weight: bold; margin-top: 5px; margin-bottom: 5px;"
			id="message"></p>
	</div>
	

	

	
	<nav class="navbar navbar-default navbar-fixed-top">
		<div class="container-fluid">
			<div class="navbar-header">
				<button type="button" class="navbar-toggle" data-toggle="collapse"
					data-target="#myNavbar">
					<span class="icon-bar"></span> <span class="icon-bar"></span> <span
						class="icon-bar"></span>
				</button>
				<a class="navbar-brand" href="home.html"><span
					class="glyphicon glyphicon-home">&nbsp;</span>AAAGHS</a>
			</div>
			<div class="collapse navbar-collapse" id="myNavbar">
				<ul class="nav navbar-nav navbar-right">
					<li><a href="login.jsp">Login</a></li>
					<li><a href="register.jsp">Register</a></li>
					<li><a href="index.jsp">Products</a></li>
					<li class="dropdown"><a class="dropdown-toggle"
						data-toggle="dropdown" href="#">Category <span class="caret"></span>
					</a>
						<ul class="dropdown-menu">
							<li><a href="index.jsp?type=Tops">Tops</a></li>
							<li><a href="index.jsp?type=Dresses">Dresses</a></li>
							<li><a href="index.jsp?type=Shirts&Blouses">Shirts&Blouses</a></li>
							<li><a href="index.jsp?type=Jeans">Jeans</a></li>
							<li><a href="index.jsp?type=Shoes">Shoes</a></li>
							<li><a href="index.jsp?type=Trousers">Trousers</a></li>
							<li><a href="index.jsp?type=Accessories">Accessories</a></li>
							<li><a href="index.jsp?type=Skirts">Skirts</a></li>
							<li><a href="index.jsp?type=Shorts">Shorts</a></li>
							<li><a href="index.jsp?type=Nightwear">Nightwear</a></li>
							<li><a href="index.jsp?type=Jumpsuits">Jumpsuits</a></li>
							<li><a href="index.jsp?type=Footwear">Footwear</a></li>
							<li><a href="index.jsp?type=Knitwear">Knitwear</a></li>
							<li><a href="index.jsp?type=Sportswear">Sportswear</a></li>
							<li><a href="index.jsp?type=Jackets & Coats">Jackets & Coats</a></li>
						</ul></li>
				</ul>
			</div>
		</div>
	</nav>
	<%
	} else if ("customer".equalsIgnoreCase(userType)) { 

	int notf = new CartServiceImpl().getCartCount((String) session.getAttribute("username"));
	%>
	<div class="container-fluid text-center"
		style="margin-top: 45px; background-color: LavenderBlush; color: red; padding: 5px;">
		<h2>SHOP YOUR STYLE</h2>
		
		<form class="form-inline" action="index.jsp" method="get">
			<div class="input-group">
				<input type="text" class="form-control" size="50" name="search"
					placeholder="Search Items" required>
				<div class="input-group-btn">
					<input type="submit" class="btn btn-danger" value="Search" />
				</div>
			</div>
		</form>
		<p align="center"
			style="color: blue; font-weight: bold; margin-top: 5px; margin-bottom: 5px;"
			id="message"></p>
	</div>
	<nav class="navbar navbar-default navbar-fixed-top">

		<div class="container-fluid">
			<div class="navbar-header">
				<button type="button" class="navbar-toggle" data-toggle="collapse"
					data-target="#myNavbar">
					<span class="icon-bar"></span> <span class="icon-bar"></span> <span
						class="icon-bar"></span>
				</button>
				<a class="navbar-brand" href="userHome.jsp"><span
					class="glyphicon glyphicon-home">&nbsp;</span>Shopping Center</a>
			</div>

			<div class="collapse navbar-collapse" id="myNavbar">
				<ul class="nav navbar-nav navbar-right">
					<li><a href="userHome.jsp"><span
							class="glyphicon glyphicon-home">Products</span></a></li>
					<li class="dropdown"><a class="dropdown-toggle"
						data-toggle="dropdown" href="#">Category <span class="caret"></span>
					</a>
						<ul class="dropdown-menu">
							
							<li><a href="userHome.jsp?type=Tops">Tops</a></li>
							<li><a href="userHome.jsp?type=Dresses">Dresses</a></li>
							<li><a href="userHome.jsp?type=Shirts&Blouses">Shirts&Blouses</a></li>
							<li><a href="userHome.jsp?type=Jeans">Jeans</a></li>
							<li><a href="userHome.jsp?type=Shoes">Shoes</a></li>
							<li><a href="userHome.jsp?type=Trousers">Trousers</a></li>
							<li><a href="userHome.jsp?type=Accessories">Accessories</a></li>
							<li><a href="userHome.jsp?type=Skirts">Skirts</a></li>
							<li><a href="userHome.jsp?type=Shorts">Shorts</a></li>
							<li><a href="userHome.jsp?type=Nightwear">Nightwear</a></li>
							<li><a href="userHome.jsp?type=Jumpsuits">Jumpsuits</a></li>
							<li><a href="userHome.jsp?type=Footwear">Footwear</a></li>
							<li><a href="userHome.jsp?type=Knitwear">Knitwear</a></li>
							<li><a href="userHome.jsp?type=Sportswear">Sportswear</a></li>
							<li><a href="userHome.jsp?type=Jackets & Coats">Jackets & Coats</a></li>
						</ul></li>
					<%
					if (notf == 0) {
					%>
					<li><a href="cartDetails.jsp"> <span
							class="glyphicon glyphicon-shopping-cart"></span>Cart
					</a></li>

					<%
					} else {
					%>
					<li><a href="cartDetails.jsp"
						style="margin: 0px; padding: 0px;" id="mycart"><i
							data-count="<%=notf%>"
							class="fa fa-shopping-cart fa-3x icon-white badge"
							style="background-color: #333; margin: 0px; padding: 0px; padding-bottom: 0px; padding-top: 5px;">
						</i></a></li>
					<%
					}
					%>
					<li><a href="orderDetails.jsp">Orders</a></li>
					<li><a href="userProfile.jsp">Profile</a></li>
					<li><a href="./LogoutSrv">Logout</a></li>
				</ul>
			</div>
		</div>
	</nav>
	<%
		}
		%>
	
</body>
</html>