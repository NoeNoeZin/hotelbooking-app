<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HotelManagement</title>
</head>
<body>
<c:import url="layouts/adminmenubar.jsp"/>
<div class="d-flex align-items-center mb-4 mt-5" id="hotels">
    <div class="text-nowrap">
        <h4 class="section-title mb-0">Hotel Management</h4>
    </div>

    <div class="ms-4" style="width: 40%; min-width: 250px;">
        <div class="input-group search-box">
            <span class="input-group-text bg-white border-end-0">
                <i class="fas fa-search text-muted"></i>
            </span>
            <input type="text" id="hotelSearchInput" class="form-control border-start-0 ps-0" 
                   placeholder="Search by hotel or location..." onkeyup="searchHotels()">
        </div>
    </div>
    <div> </div>

    <div class="ms-auto">
        <a href="addHotel.jsp" class="btn btn-add-new shadow-sm">
            <i class="fas fa-plus-circle me-2"></i>Add New Hotel
        </a>
    </div>
</div>

        <div class="row g-4" id="hotelGrid">
    <c:forEach var="h" items="${hotels}">
        <div class="col-md-3 hotel-card-item"> 
            <div class="hotel-item-card">
                <img src="images/${h.imageUrl}" class="hotel-img" onerror="this.src='https://via.placeholder.com/300x180?text=No+Image'">
                <div class="p-3">
                    <h6 class="fw-bold mb-1 hotel-name text-truncate">${h.hotelName}</h6>
                    <p class="text-muted small mb-1 hotel-location">
                        <i class="fas fa-map-marker-alt me-1"></i>${h.location}
                    </p>
                    
                    <p class="text-muted small mb-3 hotel-description" style="display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; height: 38px;">
                        ${h.description}
                    </p>

                    <div class="d-flex gap-2">
                        <a href="hotel?action=edit&id=${h.hotelId}" class="btn btn-outline-dark btn-sm flex-grow-1">Edit</a>
                        <a href="hotel?action=delete&id=${h.hotelId}" class="btn btn-outline-danger btn-sm" onclick="return confirm('Delete this hotel?')">
                            <i class="fas fa-trash"></i>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </c:forEach>
</div>

</body>
<c:import url="layouts/footer.jsp"/>
</html>