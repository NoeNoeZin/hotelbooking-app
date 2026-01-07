<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Hotel</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <style>
    
    body { 
    background-color: #f4f7f6; 
    font-family: 'Inter', sans-serif; 
    padding-top: 60px; 
}
        :root { --primary-color: #00B98E; --dark-blue: #0E2E50; }
        body { background-color: #f4f7f6; font-family: 'Inter', sans-serif; }
        .edit-card { border: none; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.08); background: #fff; }
        .form-label { font-weight: 600; color: var(--dark-blue); }
        .btn-update { background-color: var(--primary-color); border: none; color: white; padding: 10px 25px; border-radius: 8px; font-weight: 600; }
        .btn-update:hover { background-color: #009673; color: white; }
        .btn-cancel { border-radius: 8px; padding: 10px 25px; }
        .preview-img { width: 100%; max-height: 200px; object-fit: cover; border-radius: 10px; margin-bottom: 15px; border: 1px solid #ddd; }
    </style>
</head>
<body>

<c:import url="layouts/adminmenubar.jsp"/>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="edit-card p-4 p-lg-5">
                <div class="text-center mb-4">
                    <h2 class="fw-bold" style="color: var(--dark-blue);">Edit Hotel Details</h2>
                    <p class="text-muted">Update information for "${hotel.hotelName}"</p>
                </div>

                <form action="hotel?action=update" method="post">
                    
                    <input type="hidden" name="hotelId" value="${hotel.hotelId}">

                    <div class="row g-3">
                        <div class="col-12 text-center">
                            <img src="images/${hotel.imageUrl}" class="preview-img" onerror="this.src='https://via.placeholder.com/400x200?text=No+Image'">
                        </div>

                        <div class="col-12">
                            <label class="form-label">Hotel Name</label>
                            <input type="text" name="hotelName" class="form-control" value="${hotel.hotelName}" required>
                        </div>

                        <div class="col-md-8">
                            <label class="form-label">Location</label>
                            <input type="text" name="location" class="form-control" value="${hotel.location}" required>
                        </div>

                        <div class="col-md-4">
                            <label class="form-label">Rating (1-5)</label>
                            <input type="number" name="rating" class="form-control" min="1" max="5" step="0.1" value="${hotel.rating}">
                        </div>

                        <div class="col-12">
                            <label class="form-label">Description</label>
                            <textarea name="description" class="form-control" rows="4">${hotel.description}</textarea>
                        </div>

                        <div class="col-12">
                            <label class="form-label">Image Filename / URL</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fas fa-image"></i></span>
                                <input type="text" name="image_url" class="form-control" value="${hotel.imageUrl}">
                            </div>
                        </div>

                        <div class="col-12 d-flex gap-3 mt-4">
                            <button type="submit" class="btn btn-dark btn-update flex-grow-1">
                                <i class="fas fa-save me-2"></i>Update Changes
                            </button>
                            <a href="adminDashboard#hotels" class="btn btn-outline-secondary btn-cancel">
                                Cancel
                            </a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<c:import url="layouts/footer.jsp"/>
<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>