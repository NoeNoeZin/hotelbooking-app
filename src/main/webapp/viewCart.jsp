<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Shopping Cart</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/index.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body { 
            background-color: #f5f7fa; 
            padding-top: 100px; 
            font-family: 'Inter', sans-serif;
        }
        .cart-container {
            max-width: 900px; /* Table အကျယ်ကို ညှိထားပါသည် */
            margin: 0 auto;
        }
        .cart-card { 
            background: #ffffff; 
            border-radius: 12px; 
            border: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05); 
            overflow: hidden;
        }
        .cart-header {
            background-color: #1a1a1a;
            color: #ffffff;
            padding: 22px 30px;
        }
        .table thead th {
            background-color: #fafafa;
            border-bottom: 2px solid #eeeeee;
            color: #666;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 15px 30px;
        }
        .table tbody td {
            padding: 25px 30px;
            border-bottom: 1px solid #f0f0f0;
            vertical-align: middle;
        }
        .room-name {
            font-size: 1.1rem;
            font-weight: 600;
            color: #1a1a1a;
        }
        .price-text {
            font-weight: 700;
            color: #1a1a1a;
            font-size: 1.1rem;
        }
        .btn-remove {
            color: #ff4d4d;
            background: #fff5f5;
            border-radius: 8px;
            padding: 10px 14px;
            transition: 0.3s;
        }
        .btn-remove:hover {
            background: #ff4d4d;
            color: #ffffff;
        }
        .cart-footer {
            padding: 30px;
            background-color: #fcfcfc;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .btn-checkout { 
            background-color: #1a1a1a; 
            color: white; 
            border-radius: 8px; 
            padding: 12px 40px; 
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }
        .btn-checkout:hover { 
            background-color: #333; 
            color: white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>

<c:import url="layouts/userviewmenubar2.jsp"/>

<div class="container cart-container mb-5">
    <div class="cart-card">
        <div class="cart-header">
            <h4 class="mb-0"><i class="fa-solid fa-cart-flatbed me-2"></i> Your Booking Cart</h4>
        </div>
        
        <div class="table-responsive">
            <table class="table mb-0">
                <thead>
                    <tr>
                        <th>Room Type</th>
                        <th>Price Per Night</th>
                        <th class="text-end">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${sessionScope.cart}">
                        <tr>
                            <td>
                                <div class="room-name">${item.roomType}</div>
                            </td>
                            <td>
                                <div class="price-text">$${item.pricePerNight}</div>
                            </td>
                            <td class="text-end">
                                <a href="removeFromCart?roomId=${item.roomId}" class="btn-remove">
    								<i class="fa-solid fa-trash-can"></i>
								</a>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <c:if test="${empty sessionScope.cart}">
                        <tr>
                            <td colspan="3" class="text-center py-5">
                                <i class="fa-solid fa-folder-open fa-3x text-light mb-3" style="color:#ddd !important;"></i>
                                <h5 class="text-muted">Your cart is empty</h5>
                                <a href="userView" class="btn btn-dark mt-3">Back to Hotels</a>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

        <c:if test="${not empty sessionScope.cart}">
            <div class="cart-footer">
                <a href="userView" class="text-dark text-decoration-none fw-medium">
                    <i class="fa-solid fa-arrow-left ms-2"></i> Add Another Room
                </a>
                <a href="checkout" class="btn btn-checkout text-dark text-decoration-none fw-medium">
                    Confirm & Checkout <i class="fa-solid fa-arrow-right ms-2"></i>
                </a>
            </div>
        </c:if>
    </div>
</div>

<c:import url="layouts/footer.jsp"/>

<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>