<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Clean India Mission - Registration Form</title>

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

/* Background Image with Overlay */
body {
	background: url("Images/bg-image.jpg") no-repeat center center/cover;
	height: 100%;
}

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
.overlay {
	background: rgba(255, 255, 255, 0.4 0); /* light white overlay */
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
}

/* Form Card */
.eco-card {
	max-width: 650px;
	margin: auto;
	border-radius: 20px;
	background-color: #fdfdfd;
	border: 2px solid #d4edda;
}

/* Logo */
.mission-logo {
	height: 80px;
}

/* Input Fields */
.form-control, .form-select {
	border-radius: 12px;
	border: 1.5px solid #28a745;
}

.form-control:focus, .form-select:focus {
	box-shadow: 0 0 8px rgba(40, 167, 69, 0.5);
	border-color: #218838;
}

/* Button */
.eco-btn {
	border-radius: 25px;
	background: linear-gradient(90deg, #28a745, #218838);
	border: none;
	transition: 0.3s;
}

.eco-btn:hover {
	background: linear-gradient(90deg, #218838, #1e7e34);
	transform: scale(1.05);
}

footer {
	background: linear-gradient(90deg, #0f9d58, #34a853, #81c784);
}
</style>
</head>
<body>
	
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
						<li class="nav-item"><a class="nav-link" href="about.jsp">About</a></li>
						<li class="nav-item"><a class="nav-link" href="faculty.jsp">Faculty</a></li>
						<li class="nav-item"><a class="nav-link" href="adminlogin.jsp">Admin</a></li>
						<li class="nav-item ms-lg-3"><a class="btn btn-signup"
							href="sign.jsp">Sign Up</a></li>
					</ul>
				</div>
			</div>
		</nav>

	<div class="overlay">
		<div class="container my-5">
			<div class="card shadow p-4 eco-card">
				<!-- Banner / Logo -->
				<div class="text-center mb-3">
					<img src="Images/nssLogo.jpg" alt="Clean India Mission"
						class="mission-logo">
				</div>

				<h2 class="text-center mb-4 text-success">Registration Form</h2>

				<form id="userForm" action="sign">
					<!-- Username -->
					<div class="mb-3">
						<label for="username" class="form-label">Username</label> <input
							type="text" id="username" class="form-control" name="sName"
							placeholder="Enter your name" required>
					</div>

					<!-- Email -->
					<div class="mb-3">
						<label for="email" class="form-label">Email</label> <input
							type="email" id="email" class="form-control" name="sEmail"
							placeholder="Enter your email" required>
					</div>

					<!-- Education -->
					<div class="mb-3">
						<label for="education" class="form-label">Education</label> <select
							id="education" class="form-select" name="sEducation" required>
							<option value="#" disabled="Education"></option>
							<option value="">Select Education</option>
							<option value="High School">High School</option>
							<option value="Undergraduate">Undergraduate</option>
							<option value="Graduate">Graduate</option>
							<option value="Post Graduate">Post Graduate</option>
						</select>
					</div>

					<!-- Mobile No -->
					<div class="mb-3">
						<label for="mobile" class="form-label">Mobile No</label> <input
							type="tel" id="mobile" class="form-control" name="sMobileNo"
							pattern="[0-9]{10}" placeholder="Enter 10 digit number" required>
					</div>

					<!-- Interest -->
					<div class="mb-3">
						<label for="interest" class="form-label">Interest</label> <input
							type="text" id="interest" class="form-control" name="sIntrest"
							placeholder="e.g. Cleanliness, Plantation" required>
					</div>
					<!-- Blood Group -->
					<div class="mb-3">
					    <label for="bloodGroup" class="form-label">Blood Group</label>
					    <select id="bloodGroup" class="form-select" name="sBloodGroup" required>
					        <option value="">Select Blood Group</option>
					        <option value="A+">A+</option>
					        <option value="A-">A-</option>
					        <option value="B+">B+</option>
					        <option value="B-">B-</option>
					        <option value="O+">O+</option>
					        <option value="O-">O-</option>
					        <option value="AB+">AB+</option>
					        <option value="AB-">AB-</option>
					    </select>
					</div>


					<!-- Address -->
					<div class="mb-3">
						<label for="address" class="form-label">Address</label>
						<textarea id="address" class="form-control" name="sAddress"
							rows="3" placeholder="Enter your address" required></textarea>
					</div>

					<!-- Submit Button -->
					<div class="text-center">
						<a href="home.jsp" class="btn btn-secondary">Back</a>
						<button type="submit" class="btn btn-success px-4 eco-btn">Join
							Mission</button>
					</div>
				</form>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
		

</body>
</html>
