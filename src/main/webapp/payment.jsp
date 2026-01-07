<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<c:import url="layouts/adminmenubar.jsp"/>

<div id="payment-section">
        <h2 class="section-title">Payments</h2>
        <div class="table-card p-3">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>No</th>
                            <th>Name</th>
                            <th>Amount</th>
                            <th>Method</th>
                            <th class="text-end">Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${paymentList}" var="p">
                            <tr>
                                <td class="fw-bold">#${p.paymentId}</td>
                                <td>${p.username}</td>
                                <td class="fw-bold text-success">$${p.amount}</td>
                                <td><i class="fas fa-mobile-alt me-1"></i> ${p.method}</td>
                                <td class="text-end small text-muted">${p.paymentDate}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    

</body>
    <c:import url="layouts/footer.jsp"/>

</html>