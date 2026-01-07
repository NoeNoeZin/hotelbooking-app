<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User View</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/index.css">
    <style>
        .hotel-card img { height:200px; object-fit:cover; }
        .hotel-card { border:1px solid #eee; border-radius:8px; overflow:hidden; transition:.3s; }
        .hotel-card:hover { transform:translateY(-3px); box-shadow:0 8px 20px rgba(0,0,0,.08); }
    </style>
</head>
<body>
<c:import url="layouts/userviewmenubar.jsp"/>

<!-- ================= HOTEL FILTER ================= -->
<section class="container mt-5">
    <form id="filterForm" action="userView" method="get" class="row align-items-center mb-4">
    <div class="col">
        <select name="location" class="form-select" onchange="this.form.submit()">
            <option value="all">All Locations</option>
            <c:forEach var="loc" items="${locations}">
                <option value="${loc}" ${param.location == loc ? 'selected' : ''}>
                    ${loc}
                </option>
            </c:forEach>
        </select>
    </div>
</form>
</section>

<!-- ================= HOTEL LIST ================= -->
<section class="container mb-5">
    <div class="row">
        <c:forEach var="h" items="${hotels}">
            <div class="col-md-4 mb-4">
                <div class="hotel-card h-100">
                    <img src="images/${h.imageUrl}" class="w-100" alt="hotel image">
                    <div class="p-3">
                        <h5 class="mb-1">${h.hotelName}</h5>
                        <small class="text-muted">${h.location}</small>
                        <p class="mt-2 small">${h.description}</p>
                        <p class="mb-2">⭐️ ${h.rating}</p>
						<a href="hotelDetail?hotelId=${h.hotelId}" class="btn btn-outline-dark d-block mx-auto w-75">View Details</a>                    </div>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty hotels}">
            <div class="col-12 text-center text-muted">
                No hotel found for selected location.
            </div>
        </c:if>
    </div>
</section>

<!-- ================= LEAD MAGNET ================= -->
<section class="lead-magnet">
    <h2>Buy Your Freebie</h2>
    <p>freebie details</p>
    <div class="email-box">
        <input type="email" placeholder="Your email address" />
        <button>Subscribe</button>
    </div>
</section>
<!-- ================= FOOTER (UNCHANGED) ================= -->
<footer>
    <div class="footer-top">
        <!-- Column 1 -->
        <div class="footer-column">
            <div class="footer-logo">VESPERA</div>
            <p class="footer-text">
                There are many variations of passages of Lorem Ipsum available,
                but the majority have suffered alteration in some form.
            </p>
        </div><!-- Column 2 -->
        <div class="footer-column">
            <h4 class="footer-title">Quick links</h4>
            <ul class="footer-list">
                <li><a href="index">Home</a></li>
                <li><a href="#">Pages</a></li>
                <li><a href="#">About</a></li>
                <li><a href="#">Shop</a></li>
                <li><a href="#">Contact</a></li>
            </ul>
        </div><!-- Column 3 -->
        <div class="footer-column">
            <h4 class="footer-title">Support</h4>
            <ul class="footer-list">
                <li><a href="#">Style guide</a></li>
                <li><a href="#">License</a></li>
                <li><a href="#">Changelog</a></li>
                <li><a href="#">404 Error</a></li>
            </ul>
        </div>

        <!-- Column 4 -->
        <div class="footer-column">
            <h4 class="footer-title">Contact</h4>
            <p><span>Phone:</span> +95 979 590 087 9</p>
            <p><span>Address:</span> Mandalay, Myanmar</p>
        </div>
    </div>

    <div class="footer-bottom">
        <div>© 2025 VESPERA. All rights reserved.</div>
        <div class="social-icons">
            <div class="social-icon">f</div>
            <div class="social-icon">I</div>
            <div class="social-icon">in</div>
            <div class="social-icon">W</div>
        </div>
    </div>
</footer>

<script>
document.addEventListener("DOMContentLoaded", function() {
    
    const locationSelect = document.querySelector('select[name="location"]');
    
    if (locationSelect) {
        locationSelect.addEventListener('change', function() {
            
            this.closest('form').submit();
        });
    }
});</script>
</body>

</html>