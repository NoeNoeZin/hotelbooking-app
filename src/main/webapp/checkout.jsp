<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Checkout</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/index.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { background-color: #f5f7fa; padding-top: 100px; font-family: 'Inter', sans-serif; }
        .checkout-container { max-width: 850px; margin: 0 auto; }
        .checkout-card { background: #ffffff; border-radius: 12px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.05); overflow: hidden; }
        .checkout-header { background-color: #1a1a1a; color: #ffffff; padding: 22px 30px; }
        .section-title { font-weight: 700; font-size: 1.1rem; margin-bottom: 20px; color: #1a1a1a; display: flex; align-items: center; }
        .section-title i { margin-right: 10px; color: #666; }
        .summary-table thead th { background-color: #fafafa; color: #666; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 1px; padding: 12px 25px; }
        .summary-table tbody td { padding: 15px 25px; border-bottom: 1px solid #f0f0f0; }
        .form-label { font-weight: 600; font-size: 0.9rem; color: #444; margin-bottom: 8px; }
        .form-control, .form-select { padding: 12px; border-radius: 8px; border: 1px solid #dee2e6; }
        .btn-confirm { background-color: #1a1a1a; color: white; border-radius: 8px; padding: 15px; font-weight: 600; width: 100%; border: none; transition: 0.3s; }
        .btn-confirm:hover { background-color: #333; color: white; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .padding-box { padding: 35px; }
        .night-badge { background: #e3f2fd; color: #0d47a1; padding: 4px 12px; border-radius: 15px; font-size: 0.85rem; font-weight: 600; }
    </style>
</head>
<body>

<c:import url="layouts/userviewmenubar2.jsp"/>

<div class="container checkout-container mb-5">
    <div class="checkout-card">
        
        <div class="padding-box">
            <div class="table-responsive mb-4">
                <table class="table summary-table border align-middle">
                    <thead>
                        <tr>
                            <th>Room Type</th>
                            <th class="text-end">Price Per Night</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set var="totalPerNight" value="0" />
                        <c:forEach var="item" items="${sessionScope.cart}">
                            <tr>
                                <td>
                                    <div class="fw-bold">${item.roomType}</div>
                                </td>
                                <td class="text-end fw-bold">$${item.pricePerNight}</td>
                            </tr>
                            <c:set var="totalPerNight" value="${totalPerNight + item.pricePerNight}" />
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="section-title"><i class="fa-solid fa-pen-to-square"></i> Booking Details</div>
            <form action="checkout" method="post" id="bookingForm">
                <input type="hidden" name="userId" value="${sessionScope.user.id}">
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Check-in Date</label>
                        <input type="date" class="form-control" name="checkIn" id="checkIn" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Check-out Date</label>
                        <input type="date" class="form-control" name="checkOut" id="checkOut" required>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label">Payment Method</label>
                        <select class="form-select" name="method" required>
                            <option value="" disabled selected>Choose Method...</option>
                            <option value="kbzpay">KBZPay</option>
                            <option value="wavepay">WavePay</option>
                            <option value="cbpay">CBPay</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label text-primary d-flex justify-content-between">
                            Total Amount
                        </label>
                        <input type="text" class="form-control fw-bold bg-light" 
                               name="totalAmount" id="totalAmount" value="${totalPerNight}" readonly 
                               style="font-size: 1.2rem; color: #1a1a1a; border: 2px solid #eee;">
                    </div>
                </div>

                <button type="submit" class="btn btn-confirm btn-dark mt-3">
                    Pay & Confirm All Rooms <i class="fa-solid fa-circle-check ms-2"></i>
                </button>
                
                <div class="text-center mt-4">
                    <a href="viewCart" class="text-muted text-decoration-none small">
                        <i class="fa-solid fa-arrow-left me-1"></i> Back to Cart
                    </a>
                </div>
            </form>
        </div>
    </div>
</div>

<c:import url="layouts/footer.jsp"/>

<script>
    const checkInInput = document.getElementById('checkIn');
    const checkOutInput = document.getElementById('checkOut');
    const totalAmountInput = document.getElementById('totalAmount');
    const nightDisplay = document.getElementById('nightDisplay');
    
    // တစ်ညစာ စုစုပေါင်းစျေး (JSP ကနေ လှမ်းယူထားသည်)
    const basePrice = ${totalPerNight};

    function calculateTotal() {
        const checkInDate = new Date(checkInInput.value);
        const checkOutDate = new Date(checkOutInput.value);

        if (checkInInput.value && checkOutInput.value) {
            // နေ့စွဲကွာဟချက်ကို ရှာခြင်း (Milliseconds to Days)
            const timeDiff = checkOutDate.getTime() - checkInDate.getTime();
            const nightCount = Math.ceil(timeDiff / (1000 * 3600 * 24));

            if (nightCount > 0) {
                const finalTotal = basePrice * nightCount;
                totalAmountInput.value = finalTotal;
                
                // ညအိပ်အရေအတွက်ကို Badge လေးနဲ့ ပြပေးမယ်
                nightDisplay.innerText = nightCount + (nightCount > 1 ? " Nights" : " Night");
                nightDisplay.style.display = "inline-block";
            } else {
                // Check-out က Check-in ထက် စောနေရင်
                totalAmountInput.value = basePrice;
                nightDisplay.style.display = "none";
            }
        }
    }

    checkInInput.addEventListener('change', calculateTotal);
    checkOutInput.addEventListener('change', calculateTotal);
    
    // ယနေ့ထက် စောတဲ့ရက်တွေကို ရွေးမရအောင် ကန့်သတ်ခြင်း
    const today = new Date().toISOString().split('T')[0];
    checkInInput.setAttribute('min', today);
    checkInInput.addEventListener('change', function() {
        checkOutInput.setAttribute('min', this.value);
    });
</script>

<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>