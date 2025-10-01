<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About NSS - National Service Scheme</title>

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

/* ========== General Reset ========== */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	line-height: 1.6;
	background-color: #f9fafb;
	color: #333;
	padding-top: 70px; /* for fixed navbar */
}

/* ========== Navbar ========== */
.navbar {
	background: linear-gradient(90deg, #0f9d58, #34a853, #81c784);
	/* dark to light green */
}

.navbar .nav-link {
	color: #fff !important;
	font-weight: 500;
	margin: 0 8px;
	transition: color 0.3s ease;
}

.navbar .nav-link:hover, .navbar .nav-link.active {
	color: #ffd700 !important; /* golden hover */
}

.btn-signup {
	background: #ffd700;
	color: #000 !important;
	font-weight: 600;
	padding: 6px 14px;
	border-radius: 25px;
	transition: 0.3s ease;
}

.btn-signup:hover {
	background: #ffa500;
	color: #fff !important;
}

/* ========== Header Section ========== */
.header-section {
	background: #fff9c4;
	color: black;
	text-shadow: 1px 1px 4px rgba(0, 0, 0, 0.6);
	padding: 100px 20px;
}

.header-section h1 {
	font-weight: 700;
}

.header-section p {
	font-size: 1.2rem;
	margin-top: 10px;
}

.container {
	color: #000;
}

/* ========== Main Content ========== */
main h2 {
	color: #006400;
	margin-bottom: 15px;
	font-weight: 600;
}

main p, main ul {
	font-size: 1.05rem;
}

ul {
	padding-left: 20px;
}

/* Section spacing */
section {
	padding: 30px;
	border-radius: 12px;
	background: #fff;
	margin-bottom: 30px;
	box-shadow: 0 3px 6px rgba(0, 0, 0, 0.1);
}

/* Blockquote */
blockquote {
	background: #f0fff0;
	padding: 15px 20px;
	border-left: 5px solid #228b22;
	border-radius: 6px;
	font-style: italic;
}

/* ========== Footer ========== */
footer {
	background: linear-gradient(90deg, #0f9d58, #34a853, #81c784);
}

/* ========== Responsive Design ========== */
@media ( max-width : 768px) {
	.header-section {
		padding: 70px 20px;
	}
	.header-section h1 {
		font-size: 2rem;
	}
	.header-section p {
		font-size: 1rem;
	}
	section {
		padding: 20px;
	}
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
					<li class="nav-item"><a class="nav-link active" href="#">About</a></li>
					<li class="nav-item"><a class="nav-link" href="/faculty.jsp">Faculty</a></li>
					<li class="nav-item"><a class="nav-link" href="/adminlogin.jsp">Admin</a></li>
					<li class="nav-item ms-lg-3"><a class="btn btn-signup"
						href="/sign.jsp">Sign Up</a></li>
				</ul>
			</div>
		</div>
	</nav>

	<!-- About Header -->
	<header class="header-section text-center">
		<div class="container py-5">
			<h1 class="display-4">About National Service Scheme</h1>
			<p class="lead">“Not Me But You” – A journey of selfless service
				and nation building</p>
		</div>
	</header>

	<!-- About Content -->
	<main class="container my-5">
		<section class="mb-5">
			<h2>What is NSS?</h2>
			<p>
				The <strong>National Service Scheme (NSS)</strong> was launched in
				1969, the birth centenary year of Mahatma Gandhi, under the Ministry
				of Youth Affairs & Sports, Government of India. It aims to develop
				the personality of students through community service. NSS
				volunteers work to create social awareness, promote unity, and help
				build a stronger nation.
			</p>
		</section>

		<section class="mb-5">
			<h2>Objectives of NSS</h2>
			<ul>
				<li>To understand the community in which they work.</li>
				<li>To identify the needs and problems of the community and
					involve them in problem-solving.</li>
				<li>To develop social and civic responsibility.</li>
				<li>To use knowledge in finding practical solutions for
					community issues.</li>
				<li>To gain leadership qualities, democratic values, and a
					sense of discipline.</li>
			</ul>
		</section>

		<section class="mb-5">
			<h2>Major Activities of NSS</h2>
			<p>NSS conducts various regular and special activities to uplift
				society. Some key activities include:</p>
			<ul>
				<li><strong>Cleanliness Drives:</strong> Keeping the campus and
					surroundings clean.</li>
				<li><strong>Tree Plantation:</strong> Increasing green cover
					and spreading awareness about the environment.</li>
				<li><strong>Blood Donation Camps:</strong> Encouraging students
					and citizens to donate blood.</li>
				<li><strong>Health & Hygiene Awareness:</strong> Conducting
					workshops on personal and public health.</li>
				<li><strong>Educational Programs:</strong> Teaching
					underprivileged children and adult literacy campaigns.</li>\n
				<li><strong>Disaster Relief:</strong> Helping during floods,
					earthquakes, and other emergencies.</li>
			</ul>
		</section>

		<section class="mb-5">
			<h2>Special Campaigns</h2>
			<p>NSS organizes 7-day special camps in adopted villages or slum
				areas. During these camps, volunteers:</p>
			<ul>
				<li>Work on sanitation and health awareness.</li>
				<li>Promote government schemes among villagers.</li>
				<li>Conduct cultural programs to spread awareness.</li>
				<li>Organize medical check-up camps.</li>
				<li>Build unity and responsibility towards rural development.</li>
			</ul>
		</section>

		<section class="mb-5">
			<h2>NSS Motto</h2>
			<blockquote class="blockquote">
				<p>“Not Me But You” – Reflects the essence of democratic living
					and emphasizes the need for selfless service.</p>
			</blockquote>
		</section>

		<section class="mb-5">
			<h2>Benefits of Joining NSS</h2>
			<ul>
				<li>Improves leadership and communication skills.</li>
				<li>Opportunity to participate in state, national, and
					international level camps.</li>
				<li>Develops empathy, discipline, and social responsibility.</li>
				<li>Enhances personality and builds confidence.</li>
				<li>Certificate from NSS adds value to career opportunities.</li>
			</ul>
		</section>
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
