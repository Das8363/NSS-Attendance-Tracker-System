<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>NSS - Faculty Members</title>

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
/* Navbar Button */
.btn-signup {
	background: #28a745;
	color: white;
	border-radius: 25px;
	padding: 6px 16px;
	transition: 0.3s;
}

.btn-signup:hover {
	background: #218838;
	color: white;
}

.navbar {
	background: linear-gradient(90deg, #0f9d58, #34a853, #81c784);
}

/* Header Section */
.faculty-header {
	background: linear-gradient(to right, rgba(255, 255, 255, 0.7),
		rgba(200, 255, 200, 0.7)), url("nss-bg.jpg") center/cover no-repeat;
	height: 60vh;
	position: relative;
}

/* Force black text in header */
.faculty-header h1, .faculty-header p {
	color: black !important;
}

/* Faculty Cards */
.faculty-card {
	border-radius: 15px;
	overflow: hidden;
	transition: transform 0.3s ease-in-out;
}

.faculty-card:hover {
	transform: translateY(-10px);
}

.faculty-card img {
	height: 335px;
	object-fit: cover;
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
			<a class="navbar-brand" href="index.html"> <img
				src="Images/nssLogo.jpg" alt="NSS Logo" width="40" class="me-2">
				National Service Scheme
			</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse" id="navbarNav">
				<ul class="navbar-nav ms-auto align-items-lg-center">
					<li class="nav-item"><a class="nav-link" href="/home.jsp">Home</a></li>
					<li class="nav-item"><a class="nav-link" href="/about.jsp">About</a></li>
					<li class="nav-item"><a class="nav-link active" href="#">Faculty</a></li>
					<li class="nav-item"><a class="nav-link" href="/adminlogin.jsp">Admin</a></li>
					<li class="nav-item ms-lg-3"><a class="btn btn-signup"
						href="/sign.jsp">Sign Up</a></li>
				</ul>
			</div>
		</div>
	</nav>

	<!-- Header -->
	<header
		class="faculty-header text-center text-white d-flex align-items-center">
		<div class="container py-5">
			<h1 class="display-4 fw-bold">Meet Our Faculty</h1>
			<p class="lead">Guiding Lights of National Service Scheme –
				Inspiring students towards social responsibility</p>
		</div>
	</header>

	<!-- Faculty Section -->
	<main class="container my-5">
		<section class="text-center mb-5">
			<h2 class="mb-3">Our NSS Faculty Members</h2>
			<p class="text-muted">Dedicated mentors who inspire and lead
				students in their journey of service and nation-building.</p>
		</section>

		<div class="row g-4">
			<!-- Faculty 1 -->
			<div class="col-md-4">
				<div class="card faculty-card h-100 shadow-lg">
					<img class="set" src="Images/head1.jpg" class="card-img-top"
						alt="Faculty 1">
					<div class="card-body text-center">
						<h5 class="card-title">Dr. Tukaram Fisfise</h5>
						<p class="card-subtitle text-muted mb-2">Program Coordinator</p>
						<p class="card-text">Dr. Fisfise has over 15 years of
							experience in guiding students towards community development and
							leadership.</p>
					</div>
				</div>
			</div>

			<!-- Faculty 2 -->
			<div class="col-md-4">
				<div class="card faculty-card h-100 shadow-lg">
					<img src="Images/DrMallikarjunKarajgi.jpg" class="card-img-top"
						alt="Faculty 2">
					<div class="card-body text-center">
						<h5 class="card-title">Dr. Mallikarjun Karajgi</h5>
						<p class="card-subtitle text-muted mb-2">Director</p>
						<p class="card-text">specializes in health and hygiene
							awareness programs and is passionate about youth empowerment.</p>
					</div>
				</div>
			</div>

			<!-- Faculty 3 -->
			<div class="col-md-4">
				<div class="card faculty-card h-100 shadow-lg">
					<img src="Images/leader.jpg" class="card-img-top" alt="Faculty 3">
					<div class="card-body text-center">
						<h5 class="card-title">Mr. Suyog Kulkarni</h5>
						<p class="card-subtitle text-muted mb-2">Student Leader</p>
						<p class="card-text">Mr. Suyog Kulkarni Represented
							Maharashtra at National Integration Camp (Brahmpur University,
							Odisha).</p>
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
