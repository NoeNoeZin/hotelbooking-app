<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ADD NEW ADMIN</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
        :root { --primary-color: #00B98E; --dark-blue: #0E2E50; --light-bg: #f8f9fa; }
        body { font-family: 'Inter', sans-serif; background-color: var(--light-bg); color: #444; }
        .main-wrapper { margin-top: 100px; }
        .form-card { background: white; border-radius: 15px; border: none; box-shadow: 0 10px 30px rgba(0,0,0,0.08); overflow: hidden; }
        .card-header-custom { background-color: var(--dark-blue); color: white; padding: 25px; border: none; }
        .form-control { border-radius: 8px; padding: 12px 15px; border: 1px solid #dee2e6; background-color: #fcfcfc; }
        .form-control:focus { border-color: var(--primary-color); box-shadow: 0 0 0 0.25 row rgba(0, 185, 142, 0.1); }
        .btn-submit { background-color: var(--primary-color); color: white; border: none; border-radius: 8px; padding: 12px; font-weight: 600; width: 100%; transition: 0.3s; }
        .btn-submit:hover { background-color: #00a07b; transform: translateY(-2px); color: white; }
    </style>
</head>
<body>

<c:import url="layouts/adminmenubar.jsp"/>

<div class="main-wrapper container">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="form-card">
                <div class="card-header-custom text-center">
                    <h4 class="fw-bold mb-0">Create Admin Account</h4>
                    <p class="small mb-0 opacity-75">Register a new system administrator</p>
                </div>
                
                <div class="card-body p-4 p-lg-5">
                    <form action="user?mode=saveUser" method="post">
                        
                        <input type="hidden" name="role" value="ADMIN">

                        <div class="mb-4">
                            <label class="form-label small fw-bold text-uppercase">Admin Full Name</label>
                            <div class="input-group">
                                <span class="input-group-text bg-white border-end-0 text-muted"><i class="fas fa-user"></i></span>
                                <input type="text" name="userName" class="form-control border-start-0 ps-0" placeholder="e.g. John Doe" required>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label small fw-bold text-uppercase">Email Address</label>
                            <div class="input-group">
                                <span class="input-group-text bg-white border-end-0 text-muted"><i class="fas fa-envelope"></i></span>
                                <input type="email" name="email" class="form-control border-start-0 ps-0" placeholder="admin@hotel.com" required>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label small fw-bold text-uppercase">Secure Password</label>
                            <div class="input-group">
                                <span class="input-group-text bg-white border-end-0 text-muted"><i class="fas fa-lock"></i></span>
                                <input type="password" name="password" class="form-control border-start-0 ps-0" placeholder="••••••••" required>
                            </div>
                        </div>

                        <div class="alert alert-light border-0 small mb-4 py-2">
                            <i class="fas fa-info-circle text-primary me-2"></i>
                            This user will have full access to the dashboard.
                        </div>

                        <button type="submit" class="btn btn-submit shadow-sm mb-3">
                            <i class="fas fa-check-circle me-2"></i>CREATE ACCOUNT
                        </button>
                        
                        <a href="adminDashboard" class="btn btn-outline-secondary w-100 border-0 small text-decoration-none">
                            <i class="fas fa-arrow-left me-1"></i> Back to Users List
                        </a>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>