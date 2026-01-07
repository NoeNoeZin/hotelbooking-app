<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Room Booking - ${hotel.hotelName}</title>
<link  rel="stylesheet" href="css/bootstrap.min.css">
<style>
body {
        padding-top: 120px; /* Navbar အမြင့်ပေါ်မူတည်ပြီး 70px ကနေ 100px ကြား ညှိနိုင်သည် */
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
    .room-card {
        border: 1px solid #ddd;
        border-radius: 10px;
        padding: 20px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        margin-top: 30px;
    }
    .room-card h2, .room-card h3 {
        margin-bottom: 15px;
    }
    .form-label {
        font-weight: 500;
    }
    .btn-confirm {
        background-color: #343a40;
        color: #fff;
    }
    .btn-confirm:hover {
        background-color: #495057;
        color: #fff;
    }
</style>
</head>
<body>
<c:import url="layouts/userviewmenubar2.jsp"/>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6 room-card">
            <h2 class="text-center mb-3">Hotel: ${hotel.hotelName}</h2>
            <h3 class="text-center mb-4">Room: ${room.roomType}</h3>

            <p class="text-center fw-semibold">Price per night: $${room.pricePerNight}</p>

            <form action="confirmBooking" method="post">
    <input type="hidden" name="roomId" value="${room.roomId}">
    <input type="hidden" name="userId" value="${user.id}"> <div class="mb-3">
        <label for="checkIn" class="form-label">Check-in:</label>
        <input type="date" class="form-control" id="checkIn" name="checkIn" required>
    </div>

    <div class="mb-3">
        <label for="checkOut" class="form-label">Check-out:</label>
        <input type="date" class="form-control" id="checkOut" name="checkOut" required>
    </div>

    <div class="mb-3">
        <label for="method" class="form-label">Payment Method:</label>
        <select class="form-select" id="method" name="method" required>
            <option value="kbzpay">KBZPay</option>
            <option value="wavepay">WavePay</option>
            <option value="cbpay">CBPay</option>
        </select>
    </div>

    <div class="mb-3">
        <label class="form-label">Total Amount: </label>
        <input type="text" class="form-control" id="amount" name="amount" value="${room.pricePerNight}" readonly>
    </div>

    <button type="submit" class="btn btn-dark d-block mx-auto w-100">Pay & Confirm</button>
</form>

            <div class="mt-3 text-center">
                <a href="userView" class="btn btn-outline-secondary">Back to Hotels</a>
            </div>
        </div>
    </div>
</div>

<script>
    const checkInInput = document.getElementById('checkIn');
    const checkOutInput = document.getElementById('checkOut');
    const totalAmountInput = document.getElementById('amount');
    const pricePerNight = ${room.pricePerNight}; 

    function calculateAmount() {
        const checkInDate = new Date(checkInInput.value);
        const checkOutDate = new Date(checkOutInput.value);

        if (checkInInput.value && checkOutInput.value) {
            
            const diffTime = checkOutDate - checkInDate;
            const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));

            if (diffDays > 0) {
                const total = diffDays * pricePerNight;
                totalAmountInput.value = total;
            } else {
                totalAmountInput.value = pricePerNight;
                alert("Check-out date must be after Check-in date!");
                checkOutInput.value = "";
            }
        }
    }
    checkInInput.addEventListener('change', calculateAmount);
    checkOutInput.addEventListener('change', calculateAmount);
</script>

<c:import url="layouts/footer.jsp"></c:import>

<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>