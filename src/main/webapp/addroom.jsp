<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Room</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        body { 
            background-color: #f4f7f6; 
            font-family: 'Inter', sans-serif; 
            padding-top: 60px; 
        }
        .card { border: none; border-radius: 15px; }
        .card-header { background: none; border-bottom: 1px solid #eee; padding: 20px; }
        :root { --primary-color: #00B98E; }
        .btn-success { background-color: var(--primary-color); border: none; }
        .btn-success:hover { background-color: #009673; }
        
        /* Button Styling */
.btn-action {
    border-radius: 8px;
    padding: 12px 20px;
    font-weight: 600;
    transition: all 0.2s ease;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px; /* icon နဲ့ စာ ကြားအကွာအဝေး */
    border: none;
    width: 100%; /* Column ထဲမှာ အပြည့်ဖြစ်အောင် */
}

/* Save Button - Solid Green */
.btn-save {
    background-color: #00B98E;
    color: white !important;
}

.btn-save:hover {
    background-color: #009673;
    transform: translateY(-1px);
}

/* Cancel Button - Solid Gray */
.btn-cancel {
    background-color: #6c757d;
    color: white !important;
}

.btn-cancel:hover {
    background-color: #5a6268;
    transform: translateY(-1px);
}
    </style>
</head>

<c:import url="layouts/adminmenubar.jsp"/>

<body>
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm">
                    <div class="card-header">
                        <h4 class="mb-0 fw-bold"><i class="fas fa-plus-circle me-2"></i> Add New Room</h4>
                        <p class="text-muted small mb-0 mt-1">Create a new room entry for a specific hotel.</p>
                    </div>
                    <div class="card-body p-4">
                        <form action="room" method="post">
   						 <input type="hidden" name="action" value="create">
   						 
                            
                            <div class="mb-3">
                                <label class="form-label fw-bold">Select Hotel</label>
                                <select name="hotelId" class="form-select" required>
                                    <option value="">-- Select Hotel --</option>
                                    
                                    <c:forEach var="h" items="${hotels}">
                                        <option value="${h.hotelId}">${h.hotelName}</option>
                                    </c:forEach>
                                </select>
                                <div class="form-text">Choose the hotel this room belongs to.</div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Room Type</label>
                                <select name="roomType" class="form-select" required>
                                    <option value="Single Room">Single Room</option>
                                    <option value="Double Room">Double Room</option>
                                    <option value="Deluxe Room">Deluxe Room</option>
                                    <option value="Suite">Suite</option>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Price Per Night (MMK)</label>
                                <div class="input-group">
                                    <span class="input-group-text">MMK</span>
                                    <input type="number" step="0.01" name="pricePerNight" class="form-control" 
                                           placeholder="e.g. 50000" required>
                                </div>
                            </div>

                            <div class="mb-4">
                                <label class="form-label fw-bold">Initial Availability</label>
                                <select name="availability" class="form-select">
                                    <option value="true">Available Now</option>
                                    <option value="false">Under Maintenance / Hidden</option>
                                </select>
                            </div>

                            <div class="row g-3 pt-4 justify-content-center">
    <div class="col-sm-5">
        <button type="submit" class="btn btn-success w-70 py-2 fw-bold">
            <i class="fas fa-save me-2"></i>SAVE ROOM
        </button>
    </div>
    <div class="col-sm-5">
        <a href="room?action=list" class="btn btn-secondary w-70 py-2 fw-bold text-decoration-none text-center d-block">
            <i class="fas fa-times me-2"></i>CANCEL
        </a>
    </div>
</div>
                        </form>
                        
                    </div>
                </div>
            </div>
        </div>
    </div>

    <c:import url="layouts/footer.jsp"/>
    <script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>