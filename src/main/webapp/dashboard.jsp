<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        .admin-body { background: #f8fafc; display: flex; }
        .sidebar { width: 260px; background: #1e293b; min-height: 100vh; color: white; position: fixed; }
        .main-content { margin-left: 260px; width: calc(100% - 260px); min-height: 100vh; }
        .sidebar-menu li a { padding: 12px 20px; display: block; color: #cbd5e1; text-decoration: none; transition: 0.3s; }
        .sidebar-menu li a:hover, .sidebar-menu li a.active { background: #334155; color: #38bdf8; border-left: 4px solid #38bdf8; }
        .stat-card { background: white; padding: 20px; border-radius: 12px; display: flex; align-items: center; gap: 15px; box-shadow: 0 4px 6px -1px rgb(0 0 0 / 0.1); }
        .status-paid { background-color: #dcfce7; color: #166534; padding: 4px 10px; border-radius: 50px; font-size: 11px; font-weight: 600; }
        .status-pending { background-color: #fef9c3; color: #854d0e; padding: 4px 10px; border-radius: 50px; font-size: 11px; font-weight: 600; }
    </style>
</head>
<body class="admin-body">
	<c:if test="${sessionScope.userRole != 'admin'}">
	    <c:redirect url="/login.jsp" />
	</c:if>

    <div class="sidebar">
        <div class="p-4 border-b border-slate-700 text-center">
            <h3 class="text-2xl font-bold text-sky-400">Admin Panel</h3>
        </div>
        <ul class="sidebar-menu mt-4">
            <li><a href="AdminController?action=dashboard" class="active"><i class="fas fa-chart-line mr-2"></i> Overview</a></li>
            <li><a href="AdminController?action=hotelList"><i class="fas fa-hotel mr-2"></i> Hotels</a></li>
            <li><a href="AdminController?action=roomList"><i class="fas fa-hotel mr-2"></i> Rooms</a></li>
            <li><a href="AdminController?action=bookingList"><i class="fas fa-calendar-check mr-2"></i> Bookings</a></li>
            <li><a href="AdminController?action=paymentList"><i class="fas fa-file-invoice-dollar mr-2"></i> Payments</a></li>
            <li class="mt-10 border-t border-slate-700"><a href="index.jsp" class="text-red-400"><i class="fas fa-sign-out-alt mr-2"></i> Logout</a></li>
        </ul>
    </div>

    <div class="main-content">
        <header class="bg-white shadow-sm p-4 flex justify-between items-center px-8">
            <div class="p-4 border-slate-700 text-center">
            <h3 class="text-2xl font-bold text-sky-400"></h3>
            <p class="text-xs text-slate-400 uppercase tracking-widest"></p>
         </div>
            <div class="flex items-center gap-4">
                <div class="text-right">
                    <p class="text-sm font-bold m-0">System Admin</p>
                    <span class="text-xs text-green-500 font-semibold">Online</span>
                </div>
                <img src="images/default.png" alt="Admin" class="w-10 h-10 rounded-full border-2 border-sky-400">
            </div>
        </header>

        <main class="p-8">
            <h2 class="text-2xl font-bold text-slate-800 mb-6 border-l-4 border-sky-500 pl-3">Payment Management</h2>
            
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
                <div class="stat-card">
                    <div class="bg-green-100 p-3 rounded-lg text-green-600"><i class="fas fa-wallet"></i></div>
                    <div><h4 class="text-gray-500 text-sm font-medium">Total Revenue</h4><p class="text-2xl font-bold">$12,450</p></div>
                </div>
                <div class="stat-card">
                    <div class="bg-blue-100 p-3 rounded-lg text-blue-600"><i class="fas fa-receipt"></i></div>
                    <div><h4 class="text-gray-500 text-sm font-medium">Completed Payments</h4><p class="text-2xl font-bold">128</p></div>
                </div>
                <div class="stat-card">
                    <div class="bg-orange-100 p-3 rounded-lg text-orange-600"><i class="fas fa-clock"></i></div>
                    <div><h4 class="text-gray-500 text-sm font-medium">Pending Approvals</h4><p class="text-2xl font-bold">5</p></div>
                </div>
            </div>


            <div class="bg-sky-900 rounded-xl p-6 text-white flex justify-between items-center shadow-lg">
                <div>
                    <h4 class="text-xl font-bold mb-1">Financial Report available!</h4>
                    <p class="text-sky-200 text-sm m-0">The monthly revenue report for May 2025 has been generated.</p>
                </div>
                <button class="bg-sky-400 hover:bg-sky-300 text-sky-900 font-bold py-2 px-6 rounded-lg transition">
                    View Report
                </button>
            </div>
        </main>
    </div>

</body>
</html>