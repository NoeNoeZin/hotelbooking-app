<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<style>
.result-card {
    max-width: 500px;
    /* margin: 100px auto; ကို အောက်ကအတိုင်း ပြောင်းပါ */
    margin: 150px auto 50px auto; /* အပေါ်မှာ 150px ချန်လိုက်တာပါ */
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.1);
    text-align: center;
}
</style>
    <meta charset="UTF-8">
    <title>Booking Result</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <style>
        .result-card {
            max-width: 500px;
            margin: 100px auto;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            text-align: center;
        }
        .btn-back {
            margin-top: 20px;
        }
    </style>
</head>
<body>

<c:import url="layouts/userviewmenubar2.jsp"/>

<div class="result-card">
    <h2>${message}</h2>

    <a href="userView" class="btn btn-primary btn-back">Back to Hotels</a>
</div>

<c:import url="layouts/footer.jsp"/>

<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>