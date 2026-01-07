<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Bookings</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/index.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
    body { background-color: #f8f9fa; padding-top: 100px; font-family: 'Inter', sans-serif; }
    .container-custom { max-width: 1100px; margin: 0 auto; }
    
    /* Table Styling */
    .table-container {
        background: white;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.05);
    }
    .table thead th {
        border-top: none;
        background-color: #f1f3f5;
        color: #495057;
        font-weight: 600;
        padding: 15px;
    }
    .table td { padding: 15px; vertical-align: middle; border-bottom: 1px solid #dee2e6; }
    
    /* Simple Search Box */
    .simple-search {
        max-width: 300px;
        border-radius: 20px;
        padding-left: 15px;
        border: 1px solid #ced4da;
    }
    
    .status-badge {
        background: #e7f5ff;
        color: #1971c2;
        padding: 4px 12px;
        border-radius: 5px;
        font-size: 0.85rem;
        font-weight: 500;
    }
</style>
</head>
<body>

<c:import url="layouts/userviewmenubar2.jsp"/>

<div class="container container-custom mt-4 mb-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <input type="text" id="bookingSearch" class="form-control simple-search" placeholder="Search bookings...">
    </div>

    <div class="table-container">
        <div class="table-responsive">
            <table class="table" id="bookingTable">
                <thead>
                    <tr>
                        <th style="width: 80px;">No</th>
                        <th>Name</th>
                        <th>Hotel</th>
                        <th>Room Type</th>
                        <th>Check In/Out</th>
                        <th>Payment</th>
                    </tr>
                </thead>
                <tbody id="tableBody">
                    <c:forEach var="b" items="${bookingList}" varStatus="s">
                        <tr class="booking-row">
                            <td class="fw-bold text-muted">${s.count}</td>
                            <td><i class="fa-regular fa-user me-2"></i>${b.username}</td>
                            <td>
                            	<div class="fw-bold">${b.hotelName}</div>
                            </td>
                            <td>
                                <div class="fw-bold">${b.roomType}</div>
                            </td>
                            <td>
                                <div class="text-success small"><b>Check-In:</b> ${b.checkIn}</div>
                                <div class="text-danger small"><b>Check-Out:</b> ${b.checkOut}</div>
                            </td>
                            <td>
                                <span class="status-badge">${b.method}</span>
                            </td>
                        </tr>
                    </c:forEach>

                    <c:if test="${empty bookingList}">
                        <tr>
                            <td colspan="5" class="text-center py-5 text-muted">
                                <p>No bookings found.</p>
                                <a href="userView" class="btn btn-outline-primary btn-sm">Start Booking</a>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>



<script>
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('bookingSearch');
        const rows = document.querySelectorAll('.booking-row');

        searchInput.addEventListener('keyup', function() {
            const filter = searchInput.value.toLowerCase();
            
            rows.forEach(row => {
                // Row တစ်ခုချင်းစီမှာရှိတဲ့ စာသားအားလုံးကို ယူတယ်
                const text = row.innerText.toLowerCase();
                
                // စာသားပါရင် ပြမယ်၊ မပါရင် ဖျောက်မယ်
                if (text.includes(filter)) {
                    row.style.display = ""; // default row display
                } else {
                    row.style.display = "none";
                }
            });
        });
    });
    
</script><c:import url="layouts/footer.jsp"></c:import>



<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>