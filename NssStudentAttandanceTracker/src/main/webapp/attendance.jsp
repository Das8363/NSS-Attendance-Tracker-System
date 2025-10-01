<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Dashboard - Clean India Mission Atandance</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style type="text/css">
  body {
  	background: url("clean-india-bg.jpg") no-repeat center center fixed;
  	background-size: cover;
  	font-family: Arial, sans-serif;
  }

  .overlay {
  	background: rgba(255, 255, 255, 0.9);
  	min-height: 100vh;
  	display: flex;
  	align-items: center;
  	justify-content: center;
  }

  .eco-card {
  	border-radius: 12px;
  	background: #fff;
  	max-width: 1000px;
  	margin: auto;
  	width: 100%;
  }

  .mission-logo {
  	width: 80px;
  }

  .eco-btn {
  	border-radius: 8px;
  }

  .table {
  	font-size: 14px;
  }

  @media ( max-width : 768px) {
  	.eco-card {
  		padding: 15px;
  	}
  	.table {
  		font-size: 12px;
  	}
  	.btn-sm {
  		margin: 2px 0;
  		width: 100%;
  	}
  }
  </style>
  </head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">Welcome Admin</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" 
            data-bs-target="#navbarNav" aria-controls="navbarNav" 
            aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="/home.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link active" id="details-tab" href="/details.jsp">Details</a></li>
        <li class="nav-item"><a class="nav-link" id="attendance-tab" href="/attendance.jsp">Attendance</a></li>
        <li class="nav-item"><a class="nav-link" id="certification-tab" href="#">Certification</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- Page Content -->
<div class="overlay">
  <div class="container my-5">
    <div class="card shadow p-4 eco-card">
      <div class="text-center mb-3">
        <img src="Images/nssLogo.jpg" alt="Clean India Mission" class="mission-logo">
      </div>

      <h2 class="text-center mb-4 text-success">Admin Dashboard</h2>

      <!-- Attendance Section -->
      <div id="attendance-section">
        <h4 class="text-primary">Take Attendance</h4>
        <div class="table-responsive">
			<table class="table table-bordered table-striped">
			  <thead class="table-warning">
			    <tr>
			      <th>Sr. No</th>
			      <th>Student Name</th>
			      <th>Email</th>
			      <th>Attendance</th>
				  <th>Days Of Attendance</th>
				  <th>Attendance Percentile</th>
			    </tr>
			  </thead>
			  <tbody>
			    <c:forEach var="s" items="${data}" varStatus="status">
			      <tr>
			        <td>${status.index + 1}</td>
			        <td>${s.sName}</td>
			        <td>${s.sEmail}</td>
			        <td>
			          <form action="updateAttendance" method="post">
			            <input type="hidden" name="sId" value="${s.sId}" />
			            <select name="attend" class="form-select form-select-sm">
			              <option value="Present" ${s.attend == 'Present' ? 'selected' : ''}>Present</option>
			              <option value="Absent" ${s.attend == 'Absent' ? 'selected' : ''}>Absent</option>
			            </select>
			        </td>
					<td>${s.attendancePercentage}%</td>
			        <td>
			            <button type="submit" class="btn btn-success btn-sm">Save</button>
			          </form>
			        </td>
			      </tr>
			    </c:forEach>
			  </tbody>
			</table>
			</div>
      </div>

      <div class="text-center mt-3">
        <a href="sign.jsp" class="btn btn-primary">Back to Registration Form</a>
      </div>
    </div>
  </div>
</div>

<!-- Footer -->
<footer class="text-white text-center py-4">
  <div class="container">
    <p class="mb-1">&copy; 2025 National Service Scheme | All Rights Reserved</p>
    <small>Designed with ❤️ for Clean India Mission</small>
  </div>
</footer>

<!-- JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
