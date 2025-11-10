<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thanh toán - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
        }
        .checkout-card {
            max-width: 600px;
            margin: 60px auto;
            border-radius: 15px;
            border: none;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            background: #fff;
            padding: 40px;
        }
        .qr-container {
            display: flex;
            justify-content: center;
            align-items: center;
            margin-bottom: 25px;
        }
        .qr-img {
            width: 230px;
            height: 230px;
            object-fit: cover;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.15);
        }
        .btn-back {
            border-radius: 30px;
            padding: 10px 25px;
        }
        .checkout-title {
            color: #f39c12;
            font-weight: 700;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("../account/login.jsp?msg=login_required");
        return;
    }

    Integer id = (Integer) session.getAttribute("buyNowId");
    String title = (String) session.getAttribute("buyNowTitle");
    Double price = (Double) session.getAttribute("buyNowPrice");
    Integer quantity = (Integer) session.getAttribute("buyNowQuantity");

    if (id == null || title == null || price == null || quantity == null) {
%>
    <div class="container py-5 text-center">
        <h3 class="text-danger">Không tìm thấy sản phẩm để thanh toán.</h3>
        <a href="../index.jsp" class="btn btn-warning text-white mt-3">← Quay lại trang chủ</a>
    </div>
<%
        return;
    }

    double total = price * quantity;
%>

<div class="checkout-card text-center">
    <h2 class="checkout-title">💳 Thanh toán đơn hàng</h2>

    <h4 class="fw-semibold mb-2"><%= title %></h4>
    <p class="text-muted mb-1">Số lượng: <%= quantity %></p>
    <p class="fw-bold text-danger fs-5 mb-4">
        Tổng cộng: <%= String.format("%,.0f", total) %> VND
    </p>

    <div class="qr-container">
        <img src="../images/qrcode.jpg" alt="QR thanh toán" class="qr-img">
    </div>

    <p class="text-muted mb-4">Quét mã QR để thanh toán qua ngân hàng hoặc ví điện tử</p>

    <a href="../index.jsp" class="btn btn-outline-secondary btn-back">← Quay lại trang chủ</a>
</div>

<footer class="text-center mt-5 mb-3 text-muted">© 2025 BetaBook</footer>

</body>
</html>
