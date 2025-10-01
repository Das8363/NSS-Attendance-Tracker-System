<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Clean India Mission - Admin Login Form</title>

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

	<div class="overlay">
		<div class="container my-5">
			<div class="card shadow p-4 eco-card">
				<!-- Banner / Logo -->
				<div class="text-center mb-3">
					<img src="Images/nssLogo.jpg" alt="Clean India Mission"
						class="mission-logo">
				</div>

				<h2 class="text-center mb-4 text-success">Registration Form</h2>

				<form id="userForm" action="details">
					<!-- Username -->
					<div class="mb-3">
						<label for="username" class="form-label">Username</label> <input
							type="text" class="form-control" name="username"
							placeholder="Enter your Username" required>
					</div>

					<!-- Email -->
					<div class="mb-3">
						<label for="email" class="form-label">Password</label> <input
							type="password" class="form-control" name="password"
							placeholder="Enter your Password" required>
					</div>

					<!-- Submit Button -->
					<div class="text-center">
						<a href="/home.jsp" class="btn btn-secondary">Back</a>

						<button type="submit" class="btn btn-success px-4 eco-btn">Login</button>
					</div>
				</form>
			</div>
		</div>
	</div>


</body>
</html>
