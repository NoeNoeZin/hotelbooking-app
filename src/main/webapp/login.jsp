<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome - Login</title>
    </head>
<body>

<%
    // Register အောင်မြင်ရင် Alert ပြဖို့အပိုင်း
    String status = request.getParameter("registerStatus");
    if (status != null && status.equals("true")) {
%>
    <script>
        alert("Registration Success! We will send you a Welcome Email soon.");
    </script>
<%
    }
%>

    <div>
        <c:import url="layouts/loginmenubar.jsp" />
    </div>

    <section id="intro">
        <div id="carousel-example-generic" class="carousel slide">
            
            <div class="carousel-inner text-uppercase" role="listbox">
                <div class="item carousel-item-one active">
                    <div class="container d-flex flex-column align-items-center justify-content-center" style="min-height: 80vh;">
                        
                        <h3 class="carousel-position-one animate-delay carousel-title-v1 text-white mb-4"
                            data-animation="animated fadeInDown">Welcome to Login</h3>

                        <div class="carousel-position-two animate-delay carousel-subtitle-v1 bg-white p-4 rounded shadow" 
                             style="max-width: 450px; width: 100%; text-transform: none;">
                            
                            <c:if test="${not empty error}">
                                <div class="alert alert-danger p-2 mb-3" role="alert" style="font-size: 0.85rem; text-align: center;">
                                    <i class="fas fa-exclamation-circle me-2"></i> ${error}
                                </div>
                            </c:if>

                            <form action="login" method="post">
                                <input type="hidden" name="mode" value="login" />
                                
                                <div class="mb-3 text-start">
                                    <label class="form-label fw-bold small">Email / Username</label> 
                                    <input name="email" type="text" class="form-control" 
                                           placeholder="Enter your email or username" required>
                                </div>

                                <div class="mb-3 text-start">
                                    <label class="form-label fw-bold small">Password</label>
                                    <input name="password" type="password" class="form-control" 
                                           placeholder="Enter password" required>
                                </div>

                                <div class="mb-3 form-check text-start">
                                    <input type="checkbox" class="form-check-input" id="exampleCheck1"> 
                                    <label class="form-check-label small" for="exampleCheck1">Remember me</label>
                                </div>

                                <div class="d-grid gap-2">
                                    <button type="submit" class="btn btn-primary fw-bold">Login</button>
                                </div>

                                <div class="mt-3 text-center small">
                                    Don't have an account? <a href="register" class="text-decoration-none">Register here</a>
                                </div>
                            </form>
                        </div>
                        
                    </div>
                </div>
            </div>
        </div>
    </section>
    <c:import url="layouts/footer.jsp" />
    <c:import url="layouts/scripts.jsp" />
</body>
</html>