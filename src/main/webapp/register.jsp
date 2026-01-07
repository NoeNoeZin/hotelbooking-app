<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Register</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="css/registor.css">
</head>
<body>
<c:import url="layouts/loginmenubar.jsp"/>

<section id="intro">
    <div class="login-card">
        <div class="carousel-position-one">
            <h3>WELCOME TO REGISTER</h3>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger p-2 mb-3" role="alert" style="font-size: 0.8rem; text-align: center;">
                <i class="fas fa-exclamation-circle me-1"></i> ${error}
            </div>
        </c:if>
        
        <form action="register" method="post">
            <input type="hidden" name="mode" value="register">

            <div class="mb-3 text-start">
                <label class="form-label small fw-bold text-uppercase">User Name</label>
                <input name="userName" type="text" class="form-control" required />
            </div>

            <div class="mb-3 text-start">
                <label class="form-label small fw-bold text-uppercase">Email address</label>
                <input name="email" type="email" class="form-control" required />
            </div>

            <div class="mb-3 text-start">
                <label class="form-label small fw-bold text-uppercase">Password</label>
                <input name="password" type="password" class="form-control" required />
            </div>

            <div class="mb-4 text-start">
                <label class="form-label small fw-bold text-uppercase">Confirm Password</label>
                <input name="confirmPassword" type="password" class="form-control" required />
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-primary fw-bold py-2">REGISTER</button>
            </div>
            
            <div class="mt-3 text-center">
                <p class="small text-muted text-uppercase">Already have an account? 
                    <a href="login.jsp" class="text-primary text-decoration-none fw-bold">Login Here</a>
                </p>
            </div>
        </form>
    </div>
</section>

<c:import url="layouts/footer.jsp"></c:import>
<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>