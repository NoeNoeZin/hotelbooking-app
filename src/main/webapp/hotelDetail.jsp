<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${hotel.hotelName} - Details</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/hotelDetail.css">
    <style>
    	body {
        padding-top: 100px; /* Navbar အမြင့်ပေါ်မူတည်ပြီး 70px ကနေ 100px ကြား ညှိနိုင်သည် */
        background-color: #f8f9fa;
    }

    .room-card {
        border: 1px solid #ddd;
        border-radius: 10px;
        padding: 30px; /* padding နည်းနည်း ထပ်တိုးလိုက်ပါ */
        box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        background-color: #ffffff;
        /* margin-top: 30px;  <-- padding-top သုံးထားရင် ဒါကို ဖြုတ်နိုင်သည် */
    }
        .hotel-img { width:100%; height:300px; object-fit:cover; border-radius:8px; }
        .room-card { border:1px solid #ddd; border-radius:5px; padding:10px; margin-bottom:15px; }
    </style>
</head>
<body>
<c:import url="layouts/userviewmenubar2.jsp"/>
<div class="container mt-4">

    <div class="row mb-4">
        <div class="col-md-6">
            <img src="images/${hotel.imageUrl}" class="hotel-img" alt="hotel image">
        </div>
        <div class="col-md-6">
            <h2>${hotel.hotelName}</h2>
            <p><strong>Location:</strong> ${hotel.location}</p>
            <p>${hotel.description}</p>
            <p>⭐️ ${hotel.rating}</p>
        </div>
    </div>

    <h4>Rooms</h4>
    <div class="row">
        <c:forEach var="r" items="${rooms}">
            <div class="col-md-4">
                <div class="room-card">
                    <h5>${r.roomType}</h5>
                    <p>Price per night: $${r.pricePerNight}</p>
                    <p>Status: <c:choose>
                        <c:when test="${r.availability}">Available</c:when>
                        <c:otherwise>Booked</c:otherwise>
                    </c:choose></p>
                    
                    <a href="bookRoom?roomId=${r.roomId}" class="btn btn-dark d-block mx-auto w-75 ">Book Room</a>
                </div>
            </div>
        </c:forEach>
    </div>

</div>

<!-- ================= FOOTER (original) ================= -->
<footer>
    <div class="footer-top">
        <!-- Column 1 -->
        <div class="footer-column">
            <div class="footer-logo">VESPERA</div>
            <p class="footer-text">
                There are many variations of passages of Lorem Ipsum available,
                but the majority have suffered alteration in some form.
            </p>
        </div>
        <!-- Column 2 -->
        <div class="footer-column">
            <h4 class="footer-title">Quick links</h4>
            <ul class="footer-list">
                <li><a href="index">Home</a></li>
                <li><a href="#">Pages</a></li>
                <li><a href="#">About</a></li>
                <li><a href="#">Shop</a></li>
                <li><a href="#">Contact</a></li>
            </ul>
        </div>
        <!-- Column 3 -->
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

<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>