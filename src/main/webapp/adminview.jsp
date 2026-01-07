<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>ADMIN DASHBOARD</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
    	/* Add New Hotel Button Style - Simple & Clean */
.btn-add-new {
    background-color: var(--primary-color); /* ရိုးရိုးအစိမ်းရောင် */
    color: black !important;
    border: none;
    border-radius: 50px;
    padding: 10px 24px;
    font-weight: 600;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    transition: background-color 0.3s ease, transform 0.2s ease;
    white-space: nowrap;
}
.btn-add-new i {
    font-size: 1.1rem;
}
        :root { --primary-color: #00B98E; --dark-blue: #0E2E50; --light-bg: #f8f9fa; }
        body { font-family: 'Inter', sans-serif; background-color: var(--light-bg); color: #444; padding-top: 20px; }
        .main-wrapper { margin-top: 100px; padding-bottom: 50px; }
        .stats-card { background: white; border: none; border-radius: 12px; transition: 0.3s; padding: 25px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); border-left: 4px solid var(--primary-color); height: 100%; }
        .stats-icon { width: 45px; height: 45px; background: rgba(0, 185, 142, 0.1); border-radius: 10px; display: flex; align-items: center; justify-content: center; color: var(--primary-color); margin-bottom: 15px; }
        .table-card { background: white; border-radius: 15px; border: none; box-shadow: 0 5px 15px rgba(0,0,0,0.05); margin-bottom: 30px; overflow: hidden; padding: 25px; }
        .section-title { font-weight: 700; color: var(--dark-blue); position: relative; padding-bottom: 10px; margin-bottom: 25px; }
        .section-title::after { content: ''; position: absolute; left: 0; bottom: 0; width: 40px; height: 3px; background: var(--primary-color); }
        .hotel-item-card { background: white; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 10px rgba(0,0,0,0.05); transition: 0.3s; height: 100%; border: none; }
        .hotel-img { height: 180px; width: 100%; object-fit: cover; }
        .search-box { border-radius: 50px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.05); }
        .search-box input:focus { box-shadow: none; border-color: #ced4da; }
        
        .search-form-container {
    display: flex;
    align-items: center;
    gap: 15px; /* Search နဲ့ Button ကြား အကွာအဝေး */
}

.custom-search-group {
    width: 400px; /* Search box အရှည်ကို ဒီမှာ ထိန်းထားတယ် */
    background: white;
    border: 1px solid #dee2e6;
    border-radius: 50px;
    display: flex;
    overflow: hidden;
    transition: 0.3s;
}

.custom-search-group:focus-within {
    border-color: #00B98E;
    box-shadow: 0 0 8px rgba(0, 185, 142, 0.15);
}

.custom-search-input {
    border: none !important;
    box-shadow: none !important;
    padding: 10px 20px;
    flex-grow: 1;
    font-size: 14px;
}

.custom-search-btn {
    border: none;
    background: #00B98E; /* Search Button အရောင် */
    color: white;
    padding: 0 25px;
    font-weight: bold;
    transition: 0.3s;
}

.custom-search-btn:hover {
    background: #008a6a;
}
    </style>
</head>
<body>

<c:import url="layouts/adminmenubar.jsp"/>

<div class="main-wrapper">
    <div class="container">
        
        <div id="stats-section" class="row g-4 mb-5">
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon"><i class="fas fa-calendar-check"></i></div>
                    <h4 class="fw-bold m-0">${bookings.size()}</h4>
                    <p class="text-muted small mb-0">Total Bookings</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card" style="border-left-color: #007bff;">
                    <div class="stats-icon" style="color:#007bff; background:rgba(0,123,255,0.1);"><i class="fas fa-hotel"></i></div>
                    <h4 class="fw-bold m-0">${hotels.size()}</h4>
                    <p class="text-muted small mb-0">Hotels</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card" style="border-left-color: #6f42c1;">
                    <div class="stats-icon" style="color:#6f42c1; background:rgba(111,66,193,0.1);"><i class="fas fa-users"></i></div>
                    <h4 class="fw-bold m-0">${users.size()}</h4>
                    <p class="text-muted small mb-0">Users</p>
                </div>
            </div>
        </div>
        </div></div>
  <!-- -   ------------------//////////////////// -------------------------- -->
  
  
    <div class="table-card mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h4 class="section-title mb-0">Users Management</h4>
        </div>

        <div class="search-form-container">
            
            <form action="adminDashboard" method="get" class="m-0">
                <input type="hidden" name="action" value="search">
                <div class="custom-search-group">
                    <input type="text" name="keyword" class="custom-search-input" 
                           placeholder="Search by name or email...">
                    <button type="submit" class="custom-search-btn">SEARCH</button>
                </div>
            </form>

            <a href="addadmin.jsp" class="btn btn-dark shadow-sm px-4 fw-bold d-inline-flex align-items-center justify-content-center" 
   style="height: 42px; border-radius: 8px; white-space: nowrap; font-size: 14px; text-decoration: none;">
    <i class="fas fa-user-plus me-2"></i>ADD NEW ADMIN
</a>
        </div>
    </div>

    <div class="table-responsive">
        <table class="table table-hover align-middle">
            <thead class="table-light text-secondary small text-uppercase">
                <tr>
                    <th class="ps-3">ID</th>
                    <th>UserName</th>
                    <th>Email Address</th>
                    <th>Role</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="u" items="${users}">
                    <tr>
                        <td class="ps-3 fw-bold text-primary">${u.id}</td>
                        <td>
                            <div class="d-flex align-items-center">
                                <div class="bg-light rounded-circle d-flex align-items-center justify-content-center me-2" 
                                     style="width: 35px; height: 35px; border: 1px solid #eee;">
                                    <i class="fas fa-user text-secondary" style="font-size: 12px;"></i>
                                </div>
                                <span class="fw-bold text-dark">${u.userName}</span>
                            </div>
                        </td>
                        <td><span class="text-muted">${u.email}</span></td>
                        <td>
                            <c:choose>
                                <c:when test="${u.role == 'ADMIN'}">
                                    <span class="badge rounded-pill bg-danger-light text-danger border border-danger-subtle px-3 py-2" style="font-size: 11px;">
                                        <i class="fas fa-user-shield me-1"></i> ADMIN
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge rounded-pill bg-info-light text-info border border-info-subtle px-3 py-2" style="font-size: 11px;">
                                        <i class="fas fa-user me-1"></i> USER
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty userList}">
                    <tr>
                        <td colspan="5" class="text-center text-muted py-5">No users found in database.</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
        
 <!-- -----------------------///////////////////////---------------------------- -->  
        
        <div class="table-card" id="payments">
            <h4 class="section-title">Payments</h4>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light text-secondary small text-uppercase">
                        <tr>
                            <th>Booking ID</th>
                            <th>Customer</th>
                            <th>Hotel & Room</th>
                            <th>Amount</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="b" items="${bookings}">
 
        <tr>
            <td class="fw-bold text-primary">${b.bookingId}</td>
            <td>${b.username}</td>
            <td>
                <div class="fw-bold">${b.hotelName}</div>
                <div class="small text-muted">${b.roomType}</div>
            </td>                            
            <td class="fw-bold">
                <fmt:formatNumber value="${b.totalPrice}" type="number"/> MMK
            </td>
        </tr>

</c:forEach>
                        <c:if test="${empty bookings}">
                            <tr><td colspan="5" class="text-center text-muted py-5">No reservations found.</td></tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
        
         <!-- -----------------------///////////////////////---------------------------- -->  
        
 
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

 <!-- -----------------------///////////////////////---------------------------- -->  


<div class="table-card mt-5" id="rooms">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h4 class="section-title me-2">Rooms Management</h4>
        <a href="room?action=addForm" class="btn btn-add-new shadow-sm">
            <i class="fas fa-plus-circle me-2"></i>Add New Room
        </a>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <label class="form-label small fw-bold">Select Hotel</label>
            <select id="hotelFilter" class="form-select search-box" onchange="filterRooms()">
                <option value="">All Hotels</option>
                <c:forEach var="h" items="${hotels}">
                    <option value="${h.hotelName}">${h.hotelName}</option>
                </c:forEach>
            </select>
        </div>
        <div class="col-md-4">
            <label class="form-label small fw-bold">Room Type</label>
            <select id="typeFilter" class="form-select search-box" onchange="filterRooms()">
                <option value="">All Types</option>
                <option value="Single">Single Room</option>
                <option value="Double">Double Room</option>
                <option value="Deluxe">Deluxe Room</option>
            </select>
        </div>
    </div>

    <div class="table-responsive">
        <table class="table table-hover align-middle" id="roomTable">
            <thead class="table-light text-secondary small text-uppercase">
                <tr>
                    <th>Room ID</th>
                    <th style="display:none;">Hotel Hidden</th> 
                    <th>Room Type</th>
                    <th>Price Per Night</th>
                    <th>Status</th>
                    <th class="text-center">Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="r" items="${rooms}">
                    <tr class="room-row">
                        <td class="fw-bold text-primary">${r.roomId}</td>
                        <td class="hotel-val" style="display:none;">${r.hotelName}</td>
                        <td class="type-val">
                            <div class="fw-bold">${r.roomType}</div>
                        </td>
                        <td>
                            <span class="fw-bold text-dark"><fmt:formatNumber value="${r.pricePerNight}" type="number"/></span> 
                            <small class="text-muted">MMK</small>
                        </td>
                        <td>
                            <c:choose>
                                <c:when test="${r.availability}">
                                    <span class="badge rounded-pill bg-success-light text-success px-3">Available</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge rounded-pill bg-danger-light text-danger px-3">Booked</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="text-center">
                            <div class="d-flex justify-content-center gap-2">
                                <a href="room?action=edit&id=${r.roomId}" class="btn btn-sm btn-outline-dark"><i class="fas fa-edit"></i></a>
                                <a href="room?action=delete&id=${r.roomId}&hotelId=${r.hotelId}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Are you sure?')">
                                    <i class="fas fa-trash"></i>
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<script>
    function searchHotels() {
        // ၁။ Input တန်ဖိုးကို ယူပြီး lowercase ပြောင်းပါ
        let input = document.getElementById('hotelSearchInput').value.toLowerCase().trim();
        
        // ၂။ Card အားလုံးကို ယူပါ
        let cards = document.querySelectorAll('.hotel-card-item');

        cards.forEach(card => {
            // ၃။ Card တစ်ခုချင်းစီရဲ့ စာသားအားလုံးကို စုယူပါ (Name, Location, Description အကုန်ပါမယ်)
            // textContent က innerText ထက် ပိုမြန်ပြီး ပိုစိတ်ချရပါတယ်
            let cardContent = card.textContent.toLowerCase();

            // ၄။ ရိုက်လိုက်တဲ့ စာလုံး ပါမပါ စစ်ပါ
            if (cardContent.includes(input)) {
                card.style.display = ""; // ပါရင် ပြမယ်
                card.classList.add('animate__animated', 'animate__fadeIn'); // လှအောင် animation ထည့်လို့ရတယ်
            } else {
                card.style.display = "none"; // မပါရင် ဖျောက်မယ်
            }
        });
    }
</script>

<script>
function filterRooms() {
    // ၁။ Dropdown တွေဆီက ရွေးထားတဲ့ တန်ဖိုးတွေကို ယူပါ
    let hotelValue = document.getElementById('hotelFilter').value.toLowerCase();
    let typeValue = document.getElementById('typeFilter').value.toLowerCase();
    
    // ၂။ Table ထဲက Row အားလုံးကို ယူပါ
    let rows = document.querySelectorAll('.room-row');

    rows.forEach(row => {
        // ၃။ Row တစ်ခုချင်းစီမှာရှိတဲ့ Hotel Name နဲ့ Room Type စာသားတွေကို ယူပါ
        // (JSP ထဲက <td> မှာ class="hotel-val" နဲ့ class="type-val" ပါဖို့ လိုအပ်ပါတယ်)
        let hotelName = row.querySelector('.hotel-val').textContent.toLowerCase();
        let roomType = row.querySelector('.type-val').textContent.toLowerCase();

        // ၄။ Filter Logic: ရွေးထားတာနဲ့ တူသလား (သို့မဟုတ်) 'All' ဖြစ်နေသလား စစ်ပါတယ်
        let hotelMatch = (hotelValue === "" || hotelName.includes(hotelValue));
        let typeMatch = (typeValue === "" || roomType.includes(typeValue));

        // ၅။ အခြေအနေ နှစ်ခုလုံး ကိုက်ညီရင် ပြမယ်၊ မကိုက်ရင် ဖျောက်မယ်
        if (hotelMatch && typeMatch) {
            row.style.display = "";
        } else {
            row.style.display = "none";
        }
    });
}
</script>
<script src="js/bootstrap.bundle.min.js"></script>
</body>
<c:import url="layouts/footer.jsp"></c:import>
</html>