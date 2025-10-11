<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>NSS Certificate Generator</title>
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
  <link href="https://fonts.googleapis.com/css2?family=Great+Vibes&family=Inter:wght@400;600&display=swap" rel="stylesheet">
  <style>
    body { background: #f0f2f5; font-family: 'Inter', Arial, sans-serif; padding-top: 80px; }
    
    /* Certificate container */
    .certificate {
      position: relative;
      max-width: 900px;
      width: 95%;
      margin: 40px auto;
      padding: 60px 50px;
      text-align: center;
      background: #fff;
      border-radius: 20px;
      box-shadow: 0 15px 40px rgba(0,0,0,0.25);
      overflow: hidden;
    }

    /* NSS Watermark */
    .certificate::before {
      content: "";
      position: absolute;
      top: 50%;
      left: 50%;
      width: 400px;
      height: 400px;
      background: url('Images/nssLogo.jpg') no-repeat center center;
      background-size: contain;
      opacity: 0.08;
      transform: translate(-50%, -50%);
      pointer-events: none;
    }

    h1.title {
      font-family: 'Great Vibes', cursive;
      font-size: 60px;
      color: #1b5e20;
      margin-bottom: 10px;
    }

    .sub-title {
      font-size: 20px;
      font-style: italic;
      color: #333;
      margin-bottom: 30px;
    }

    h2.name {
      font-size: 38px;
      font-weight: 700;
      margin: 15px 0;
      color: #27632a;
    }

    .details {
      font-size: 18px;
      color: #555;
      margin-bottom: 40px;
    }

    .issued {
      position: absolute;
      bottom: 50px;
      left: 50px;
      font-size: 14px;
      color: #777;
    }

    .footer-sign {
      position: absolute;
      bottom: 30px;
      right: 50px;
      text-align: center;
      font-size: 14px;
      color: #333;
    }

    .footer-sign img {
      max-width: 140px;
      display: block;
      margin: 0 auto 6px;
    }

    /* Top images in certificate */
    .cert-top-images {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 25px;
    }
    .cert-top-images img {
      width: 70px;
      height: 70px;
      object-fit: cover;
      border-radius: 50%;
    }

    /* Form styles */
    .form-select, .btn { transition: 0.3s; }
    .form-select:focus { box-shadow: 0 0 8px rgba(0,128,0,0.5); }
    .btn-success:hover { background-color: #27632a; }

    /* Responsive */
    @media(max-width:768px){
      .certificate { padding: 40px 30px; }
      h1.title { font-size: 50px; }
      h2.name { font-size: 30px; }
      .cert-top-images img { width: 60px; height: 60px; }
    }
    @media(max-width:480px){
      .certificate { padding: 30px 20px; }
      h1.title { font-size: 40px; }
      h2.name { font-size: 24px; }
      .cert-top-images img { width: 50px; height: 50px; }
    }
  </style>
</head>
<body>
	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark bg-success shadow-sm fixed-top">
	  <div class="container d-flex justify-content-between align-items-center">
	    <a class="navbar-brand d-flex align-items-center" href="#">
	      <img src="Images/nssLogo.jpg" alt="NSS Logo" width="45" height="45" class="rounded-circle me-2">
	      <span>NSS Certificate Panel</span>
	    </a>
	    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
	      <span class="navbar-toggler-icon"></span>
	    </button>
	    <div class="collapse navbar-collapse" id="navbarNav">
	      <ul class="navbar-nav ms-auto">
	        <li class="nav-item"><a class="nav-link" href="/home">Home</a></li>
	        <li class="nav-item"><a class="nav-link" href="/details">Details</a></li>
	        <li class="nav-item"><a class="nav-link active" href="/certificate">Certificate</a></li>
	        <li class="nav-item"><a class="nav-link" href="/logout">Logout</a></li>
	      </ul>
	    </div>
	  </div>
	</nav>

  <div class="container">
    <h2 class="text-center mb-4">NSS Certificate Generator</h2>

    <!-- Student Selection Form -->
    <form action="/certificate" method="post" class="text-center mb-4">
      <div class="row justify-content-center">
        <div class="col-md-4 mb-2">
          <select name="studentId" class="form-select" required>
            <option value="">-- Select Student --</option>
            <c:forEach var="s" items="${students}">
              <option value="${s.sId}" ${selectedStudent != null && selectedStudent.sId == s.sId ? 'selected' : ''}>
                ${s.sName} (${s.sEmail})
              </option>
            </c:forEach>
          </select>
        </div>
        <div class="col-md-2 mb-2">
          <button type="submit" class="btn btn-success w-100">Generate</button>
        </div>
      </div>
    </form>

    <!-- Certificate Preview -->
    <c:if test="${not empty selectedStudent}">
      <div id="certificate" class="certificate">
        <!-- Top images on certificate -->
        <div class="cert-top-images">
          <img src="Images/ambedkar.jpg" alt="Dr. Ambedkar">
          <img src="Images/75amrut.jpg" alt="75 Amrut Mahotsav">
          <img src="Images/shivaji.jpg" alt="Shri Shivaji Maharaj">
        </div>

        <h1 class="title">Certificate of Appreciation</h1>
        <p class="sub-title">This is proudly presented to</p>
        <h2 class="name">${selectedStudent.sName}</h2>
        <p class="details">
          For exemplary participation in NSS activities with an attendance of
          <strong>${selectedStudent.attendancePercentage}%</strong><br>
          Blood Group is <strong>${selectedStudent.sBloodGroup}</strong>
        </p>

        <div class="issued">Issued on: <%= java.time.LocalDate.now() %></div>

        <div class="footer-sign">
          <img src="Images/digital-sign.jpg" alt="Digital Signature">
          <div>Programme Officer</div>
        </div>
      </div>

      <div class="text-center mt-3">
        <button id="downloadBtn" class="btn btn-primary">Download Certificate (PDF)</button>
      </div>
    </c:if>
  </div>

  <!-- JS for PDF download -->
  <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
  <script>
    document.getElementById("downloadBtn")?.addEventListener("click", async function() {
      const certificate = document.getElementById("certificate");
      if(!certificate) return;

      this.textContent = "Preparing PDF...";
      this.disabled = true;

      const { jsPDF } = window.jspdf;
      const canvas = await html2canvas(certificate, { scale: 2 });
      const imgData = canvas.toDataURL("image/png");

      const pdf = new jsPDF("landscape", "pt", "a4");
      const pageWidth = pdf.internal.pageSize.getWidth();
      const pageHeight = pdf.internal.pageSize.getHeight();

      const imgWidth = pageWidth;
      const imgHeight = canvas.height * (pageWidth / canvas.width);
      const y = (pageHeight - imgHeight) / 2;

      pdf.addImage(imgData, "PNG", 0, y, imgWidth, imgHeight);
      pdf.save("NSS-Certificate.pdf");

      this.textContent = "Download Certificate (PDF)";
      this.disabled = false;
    });
  </script>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
