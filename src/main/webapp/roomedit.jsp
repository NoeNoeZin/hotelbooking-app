<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Room</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
    	    body { 
    background-color: #f4f7f6; 
    font-family: 'Inter', sans-serif; 
    padding-top: 60px; 
}
    	
    	
    </style>
</head>

<c:import url="layouts/adminmenubar.jsp"/>
<body class="bg-light">

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow">
                    <div class="card-header text-black">
                        <h4 class="mb-0"><i class="fas fa-edit me-2"></i> Edit Room Details</h4>
                    </div>
                    <div class="card-body p-4">
                        
                        <form action="room?action=update" method="post">
                            <input type="hidden" name="roomId" value="${room.roomId}">

                            <div class="mb-3">
                                <label class="form-label fw-bold">Select Hotel</label>
                                <select name="hotelId" class="form-select" required>
                                    <option value="">-- Choose Hotel --</option>
                                    <c:forEach var="h" items="${hotels}">
                                        <option value="${h.hotelId}" 
                                            <c:if test="${h.hotelId == room.hotelId}">selected</c:if>>
                                            ${h.hotelName}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="mb-3">
    <label class="form-label fw-bold">Room Type</label>
    <select name="roomType" class="form-select" required>
        <option value="Single Room" ${room.roomType == 'Single Room' ? 'selected' : ''}>Single Room</option>
        <option value="Double Room" ${room.roomType == 'Double Room' ? 'selected' : ''}>Double Room</option>
        <option value="Deluxe Room" ${room.roomType == 'Deluxe Room' ? 'selected' : ''}>Deluxe Room</option>
        <option value="Suite" ${room.roomType == 'Suite' ? 'selected' : ''}>Suite</option>
    </select>
</div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Price Per Night ($)</label>
                                <input type="number" step="0.01" name="pricePerNight" class="form-control" 
                                       value="${room.pricePerNight}" required>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold">Availability</label>
                                <select name="availability" class="form-select">
                                    <option value="true" ${room.availability ? 'selected' : ''}>Available</option>
                                    <option value="false" ${!room.availability ? 'selected' : ''}>Occupied / Maintenance</option>
                                </select>
                            </div>

                            <div class="d-flex gap-2">
                                <button type="submit" class="btn btn-success flex-grow-1 fw-bold">
                                    UPDATE ROOM
                                </button>
                                <a href="adminDashboard" class="btn btn-secondary flex-grow-1">CANCEL</a>
                            </div>
                        </form>
                        
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="js/bootstrap.bundle.min.js"></script>
</body>
<c:import url="layouts/footer.jsp"/>
</html>