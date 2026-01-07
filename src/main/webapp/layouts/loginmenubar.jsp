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
        <a href="#" class="btn" style="color: white;">Home</a>
        <a href="myproject_about.html" class="btn  position-relative" style="color: white;">About</a>
        <a href="service.jsp" class="btn  position-relative" style="color: white;">Service</a>
        <a href="login" class="btn btn-login position-ralative " style="color: white;">Login</a>
        <a href="register" class="btn btn-register position-ralative " style="color: white;">Register</a>
        <div id="loginModal" class="login-modal btn-login">
        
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
 

    <script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>