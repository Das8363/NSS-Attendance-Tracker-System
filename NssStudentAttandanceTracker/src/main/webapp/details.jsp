<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Attendance Details - NSS Tracker</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
/* Navbar styling */
.navbar {
	background: linear-gradient(90deg, #0f9d58, #34a853, #81c784);
}
.navbar-brand img {
	height: 45px;
	width: 45px;
	border-radius: 50%;
	margin-right: 10px;
}
.navbar-brand span {
	font-weight: 600;
	font-size: 20px;
	color: white;
}

/* Table styling */
table {
	background: #fff;
	border-radius: 10px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}
thead {
	background: #34a853;
	color: white;
}
th, td {
	text-align: center;
	vertical-align: middle;
	font-size: 15px;
}

/* Buttons */
.btn-save {
	background: #0f9d58;
	color: white;
	font-weight: 500;
	border-radius: 25px;
	padding: 8px 22px;
}
.btn-save:hover {
	background: #34a853;
}

/* Page Header */
h2 {
	color: #2e7d32;
	margin-bottom: 20px;
	font-weight: 600;
}

/* Footer */
footer {
	background: linear-gradient(90deg, #0f9d58, #34a853, #81c784);
	color: white;
	padding: 10px;
	text-align: center;
	margin-top: 30px;
	border-top-left-radius: 20px;
	border-top-right-radius: 20px;
	font-size: 14px;
}

/* Responsive Fixes */
@media (max-width: 768px) {
	h2 {
		font-size: 20px;
	}
	.navbar-brand span {
		font-size: 16px;
	}
	table {
		font-size: 13px;
	}
}
</style>
</head>
<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark shadow-sm fixed-top">
		<div class="container">
			<a class="navbar-brand d-flex align-items-center" href="#">
				<img src="Images/nssLogo.jpg" alt="NSS Logo">
				<span>NSS Admin Panel</span>
			</a>

			<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse" id="navbarNav">
				<ul class="navbar-nav ms-auto">
					<li class="nav-item"><a class="nav-link" href="/home">Home</a></li>
					<li class="nav-item"><a class="nav-link" href="/about">About</a></li>
					<li class="nav-item"><a class="nav-link" href="/faculty">Faculty</a></li>
					<li class="nav-item"><a class="nav-link active" href="/details">Details</a></li>
					<li class="nav-item"><a class="nav-link" href="/certificate">Certificate</a></li>
					<li class="nav-item"><a class="nav-link" href="/adminlogin">Logout</a></li>
				</ul>
			</div>
		</div>
	</nav>

	<!-- Main Container -->
	<div class="container" style="margin-top: 100px;">
		<h2 class="text-center mb-4">Student Attendance Management</h2>

		<form action="/attendance/save" method="post" modelAttribute="form">
		    <div class="table-responsive">
		        <table class="table table-bordered align-middle">
		            <thead>
		                <tr>
		                    <th>ID</th>
		                    <th>Name</th>
		                    <th>Email</th>
		                    <th>Education</th>
		                    <th>Mobile</th>
		                    <th>Interest</th>
		                    <th>Address</th>
		                    <th>Attendance</th>
		                    <th>Days Attended</th>
		                    <th>Percentage</th>
		                </tr>
		            </thead>
		            <tbody>
		                <c:forEach var="s" items="${data}" varStatus="loop">
		                    <tr>
		                        <td>
		                            ${s.sId}
		                            <input type="hidden" name="students[${loop.index}].sId" value="${s.sId}" />
		                        </td>
		                        <td>${s.sName}</td>
		                        <td>${s.sEmail}</td>
		                        <td>${s.sEducation}</td>
		                        <td>${s.sMobileNo}</td>
		                        <td>${s.sIntrest}</td>
		                        <td>${s.sAddress}</td>
		                        <td>
		                            <select class="form-select" name="students[${loop.index}].attend">
		                                <option value="Not Taken" ${s.attend == 'Not Taken' ? 'selected' : ''}>Not Taken</option>
		                                <option value="Present" ${s.attend == 'Present' ? 'selected' : ''}>Present</option>
		                                <option value="Absent" ${s.attend == 'Absent' ? 'selected' : ''}>Absent</option>
		                            </select>
		                        </td>
		                        <td>${s.daysofAttend}</td>
		                        <td>${s.attendancePercentage}%</td>
		                    </tr>
		                </c:forEach>
		            </tbody>
		        </table>
		    </div>
		    <div class="text-center mt-4">
		        <button type="submit" class="btn btn-save">Save Attendance</button>
		    </div>
		</form>
	</div>

	<footer>
		<p>© 2025 NSS Student Attendance Tracker | All Rights Reserved</p>
	</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
