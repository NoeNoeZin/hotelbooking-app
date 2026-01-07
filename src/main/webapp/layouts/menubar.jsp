<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Menu</title>
    <link rel="stylesheet" href="css/index.css">
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<header>
    <div class="container-fluid">
      <div class="Plogo">
      <h1>VESPERA</h1>
      </div>

      <!-- navigation-menu -->
      <nav class="navigation-menu">
        <a href="index.jsp" class="btn" style="color: white;">Home</a>
        <a href="myproject_about.html" class="btn  position-relative" style="color: white;">About</a>
        <a href="service.jsp" class="btn  position-relative" style="color: white;">Service</a>
        <a href="login" class="btn btn-login position-ralative " style="color: white;">Login</a>
        <div id="loginModal" class="login-modal">
        
        <!-- <div class="login-content">
        <span class="close-btn" onclick="hideLogin()">&times;</span>
          <form>
          <input type="text" placeholder="Username" required />
          <input type="password" placeholder="Password" required />
          <button type="submit">Login</button>
    </form>
  </div> -->

    </div>
      </nav>
  
  
  </header>
  <!-- slide arrow -->
  <div class="carousel slide" id="myslide" data-bs-ride="carousel">
        <!-- <button class="carousel-control-prev" data-bs-target="#myslide" data-bs-slide="prev">
            <span class="carousel-control-prev-icon"></span>
        </button>
        <button class="carousel-control-next" data-bs-target="#myslide" data-bs-slide="next">
            <span class="carousel-control-next-icon"></span>
        </button> -->
        
        <div class="carousel-inner">
            <div class="carousel-item active" data-bs-interval="2000">
                <img src="images/design1.png" alt="" class="w-100"> 
            </div>
            <div class="carousel-item" data-bs-interval="2000">
                <img src="images/design2.png" alt="" class="w-100"> 
            </div>
            <div class="carousel-item" data-bs-interval="2000">
                <img src="images/design3.png" alt="" class="w-100"> 
            </div>
            <div class="carousel-item" data-bs-interval="2000">
                <img src="images/design4.png" alt="" class="w-100"> 
            </div>
        </div>
        <div class="carousel-indicators">
            <button data-bs-target="#myslide" data-bs-slide-to="0" class="active"></button>
            <button data-bs-target="#myslide" data-bs-slide-to="1"></button>
            <button data-bs-target="#myslide" data-bs-slide-to="2"></button>
            <button data-bs-target="#myslide" data-bs-slide-to="3"></button>
        </div>
    </div>
	

    <script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>