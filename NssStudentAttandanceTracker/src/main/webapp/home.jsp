<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>NSS - Clean India Mission</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">


<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style type="text/css">

/* General */
body {
	margin: 0;
	padding: 0;
	font-family: 'Segoe UI', sans-serif;
	background: #f8f9fa;
	color: #333;
}

/* Navbar - keep solid green */
.navbar {
	background: linear-gradient(90deg, #0f9d58, #34a853, #81c784);
	padding: 0.7rem 1rem;
	transition: all 0.3s ease;
}

.navbar-brand {
	font-weight: bold;
	font-size: 1.3rem;
	display: flex;
	align-items: center;
	color: #fff !important;
	letter-spacing: 1px;
}

.navbar-brand img {
	border-radius: 50%;
	border: 2px solid white;
}

.navbar-nav .nav-link {
	color: #fff !important;
	margin: 0 10px;
	font-weight: 500;
	transition: 0.3s;
}

.navbar-nav .nav-link:hover {
	color: #ffeb3b !important;
}

.btn-signup {
	background: #ffeb3b;
	color: #000 !important;
	font-weight: 600;
	border-radius: 25px;
	padding: 6px 18px;
	transition: 0.3s;
}

.btn-signup:hover {
	background: #fbc02d;
}

/* Header */
.header-section {
	background: #fff9c4; /* soft yellow */
	border-bottom-left-radius: 40px;
	border-bottom-right-radius: 40px;
	margin-top: 70px; /* space for fixed navbar */
}

.header-section h1 {
	color: #2e7d32;
	font-weight: bold;
}

.header-section p {
	color: #444;
}

/* Main */
main h2 {
	color: #2e7d32;
}

main img {
	border-radius: 12px;
	transition: transform 0.3s;
}

main img:hover {
	transform: scale(1.05);
}

/* Highlight Cards */
.bg-light-green {
	background: #e8f5e9;
}

.bg-light-yellow {
	background: #fffde7;
}

.bg-light-blue {
	background: #e3f2fd;
}

.card {
	border-radius: 15px;
	transition: transform 0.3s, box-shadow 0.3s;
}

.card:hover {
	transform: translateY(-5px);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
}

.card-title {
	color: #2e7d32;
	font-weight: 600;
}

/* Footer */
footer {
	background: linear-gradient(90deg, #0f9d58, #34a853, #81c784);
}
</style>
</head>
<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark shadow-sm fixed-top">
		<div class="container">
			<a class="navbar-brand" href="#"> <img src="Images/nssLogo.jpg"
				alt="NSS Logo" width="40" class="me-2"> National Service
				Scheme
			</a>

			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse" id="navbarNav">
				<ul class="navbar-nav ms-auto align-items-lg-center">
					<li class="nav-item"><a class="nav-link active" href="#">Home</a></li>
					<li class="nav-item"><a class="nav-link" href="/about.jsp">About</a></li>
					<li class="nav-item"><a class="nav-link" href="/faculty.jsp">Faculty</a></li>
					<li class="nav-item"><a class="nav-link" href="/adminlogin.jsp">Admin</a></li>
					<li class="nav-item ms-lg-3"><a class="btn btn-signup"
						href="/sign.jsp">Sign Up</a></li>
				</ul>
			</div>
		</div>
	</nav>

	<!-- Header Section -->
	<header class="header-section text-center">
		<div class="container py-5">
			<h1 class="display-4">Not Me But You !</h1>
			<p class="lead">Join hands with NSS to create a cleaner, greener,
				and healthier India.</p>
			<a href="sign.jsp" class="btn btn-signup mt-3">Sign Up</a>
		</div>
	</header>

	<!-- Main Section -->
	<main class="container my-5">
		<div class="row g-4 align-items-center">
			<div class="col-md-6">
				<img src="Images/clean-india.jpg" alt="Clean India Campaign"
					class="img-fluid rounded shadow">
			</div>
			<div class="col-md-6">
				<h2>About Clean India Mission</h2>
				<p>The Clean India Mission, also known as Swachh Bharat Abhiyan,
					is a nationwide campaign initiated to eliminate open defecation,
					improve solid waste management, and create a cleaner environment.
					NSS plays a key role in spreading awareness and actively
					participating in cleanliness drives.</p>
				<a href="#" class="btn btn-success mt-3">Learn More</a>
				<!--give the link of about to this -->
			</div>
		</div>

		<!-- Highlight Cards -->
		<div class="row mt-5 text-center">
			<div class="col-md-4">
				<div class="card bg-light-green shadow-sm p-3">
					<img src="Images/community-clean.jpg" class="card-img-top rounded"
						alt="Volunteers Cleaning">
					<div class="card-body">
						<h5 class="card-title">Community Cleaning</h5>
					</div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card bg-light-yellow shadow-sm p-3">
					<img src="Images/tree-plantation.jpg" class="card-img-top rounded"
						alt="Tree Plantation">
					<div class="card-body">
						<h5 class="card-title">Tree Plantation</h5>
					</div>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card bg-light-blue shadow-sm p-3">
					<img src="Images/campain.jpg" class="card-img-top rounded"
						alt="Awareness Drive">
					<div class="card-body">
						<h5 class="card-title">Awareness Campaigns</h5>
					</div>
				</div>
			</div>
		</div>
	</main>

	<!-- Footer -->
	<footer class="text-white text-center py-4">
		<div class="container">
			<p class="mb-1">&copy; 2025 National Service Scheme | All Rights
				Reserved</p>
			<small>Designed with ❤️ for Clean India Mission</small>
		</div>
	</footer>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
