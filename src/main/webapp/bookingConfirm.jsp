<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Booking Confirmation</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>

<c:import url="layouts/userviewmenubar2.jsp"/>


<div class="container text-center" style="margin-top: 120px; min-height: 400px;">
    <h1 style="color:green;">Booking Complete!</h1>
    <a href="userView" class="btn btn-primary mt-3">Back to Hotels</a>
</div>

<c:import url="layouts/footer.jsp"></c:import>

</body>
</html>