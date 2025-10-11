<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login - NSS Tracker</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
/* Full screen background with watermarks */
body {
    height: 100vh;
    margin: 0;
    font-family: 'Arial', sans-serif;
    display: flex;
    align-items: center;
    justify-content: center;
    background: #f2f2f2;
    position: relative;
    overflow: hidden;
}

/* NSS Logo watermark */
body::before {
    content: "";
    position: absolute;
    top: 20px;
    left: 20px;
    width: 150px;
    height: 150px;
    background: url('Images/nss-logo.png') no-repeat center center;
    background-size: contain;
    opacity: 0.08;
}

/* NSS Community watermark */
body::after {
    content: "";
    position: absolute;
    bottom: 20px;
    right: 20px;
    width: 200px;
    height: 200px;
    background: url('Images/nss-community.png') no-repeat center center;
    background-size: contain;
    opacity: 0.08;
}

/* Centered card */
.login-card {
    position: relative;
    z-index: 1;
    max-width: 400px;
    width: 90%;
    padding: 40px;
    border-radius: 20px;
    background: linear-gradient(135deg, #ffffff, #e6f5e6);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.login-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
}

.login-card h2 {
    text-align: center;
    margin-bottom: 30px;
    font-weight: 700;
    color: #28a745;
    letter-spacing: 1px;
}

.form-control {
    border-radius: 12px;
    padding: 10px 15px;
    margin-bottom: 20px;
    border: 1px solid #ccc;
    transition: border-color 0.3s;
}

.form-control:focus {
    border-color: #28a745;
    box-shadow: none;
}

.btn-login {
    width: 100%;
    padding: 12px;
    border-radius: 12px;
    font-weight: bold;
    background: #28a745;
    color: #fff;
    transition: background 0.3s;
}

.btn-login:hover {
    background: #218838;
}

.login-error {
    color: red;
    text-align: center;
    margin-top: 10px;
    font-weight: 500;
}

/* Responsive adjustments */
@media (max-width: 480px) {
    .login-card {
        padding: 30px 20px;
    }
    body::before, body::after {
        width: 100px;
        height: 100px;
    }
}
</style>
</head>
<body>
<div class="login-card">
    <h2>Admin Login</h2>
    <form action="${pageContext.request.contextPath}/adminlogin" method="post">
        <input type="text" name="username" class="form-control" placeholder="Username" required>
        <input type="password" name="password" class="form-control" placeholder="Password" required>
        <button type="submit" class="btn btn-login">Login</button>
        <c:if test="${not empty login_fail}">
            <p class="login-error">${login_fail}</p>
        </c:if>
    </form>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
