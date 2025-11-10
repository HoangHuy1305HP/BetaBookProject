<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Book, model.User" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Giỏ hàng của bạn</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body style="background-color: #f8f9fa;">

<%
    // 🟠 Kiểm tra đăng nhập
    User user = (User) session.getAttribute("user");
    if (user == null) {
        session.setAttribute("redirectAfterLogin", request.getRequestURI());
        response.sendRedirect("../account/login.jsp?msg=login_required");
        return;
    }

    // 🟢 Lấy giỏ hàng
    List<Book> cart = (List<Book>) session.getAttribute("cart");
%>

<div class="container my-5">
    <h2 class="text-center text-warning fw-bold mb-4">🛒 Giỏ hàng của bạn</h2>

    <%
        if (cart == null || cart.isEmpty()) {
    %>
        <div class="text-center py-5">
            <h4 class="text-muted mb-3">Giỏ hàng của bạn đang trống</h4>
            <a href="../index.jsp" class="btn btn-warning text-white mt-3">
                <i class="fas fa-arrow-left"></i> Quay lại trang chủ
            </a>
        </div>
    <%
        } else {
            double total = 0;
    %>

        <table class="table table-bordered text-center align-middle shadow-sm bg-white">
            <thead class="table-warning">
                <tr>
                    <th>Ảnh</th>
                    <th>Tên sách</th>
                    <th>Tác giả</th>
                    <th>Giá</th>
                    <th>Số lượng</th>
                    <th>Thành tiền</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <%
                    for (Book b : cart) {
                        double subtotal = b.getPrice() * b.getQuantity();
                        total += subtotal;
                %>
                    <tr>
                        <td><img src="<%= b.getImage() %>" width="80"></td>
                        <td><%= b.getTitle() %></td>
                        <td><%= b.getAuthor() %></td>
                        <td><%= String.format("%,.0f", b.getPrice()) %> VND</td>
                        <td><%= b.getQuantity() %></td>
                        <td><%= String.format("%,.0f", subtotal) %> VND</td>
                        <td>
                            <form action="removeFromCart.jsp" method="post" style="display:inline;">
                                <input type="hidden" name="id" value="<%= b.getId() %>">
                                <button type="submit" class="btn btn-danger btn-sm">
                                    <i class="fas fa-trash"></i> Xóa
                                </button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>

        <div class="d-flex justify-content-between align-items-center mt-4">
            <a href="../index.jsp" class="btn btn-outline-secondary">
                <i class="fas fa-arrow-left"></i> Tiếp tục mua hàng
            </a>
            <div class="text-end">
                <h5 class="fw-bold text-danger mb-3">Tổng cộng: <%= String.format("%,.0f", total) %> VND</h5>
                <button class="btn btn-success" data-bs-toggle="modal" data-bs-target="#qrModal">
                    <i class="fas fa-money-bill-wave"></i> Thanh toán
                </button>
            </div>
        </div>

        <!-- 💳 Modal hiển thị mã QR -->
        <div class="modal fade" id="qrModal" tabindex="-1" aria-hidden="true">
          <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content text-center">
              <div class="modal-header bg-warning text-white">
                <h5 class="modal-title fw-bold">Quét mã để thanh toán</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
              </div>
              <div class="modal-body">
                <img src="../images/qr.png" alt="QR Thanh toán" class="img-fluid rounded shadow mb-3" style="max-width: 250px;">
                <h6 class="fw-semibold">Ngân hàng: <span class="text-primary">VietQR - Napas247</span></h6>
                <p class="text-muted mb-1">Tên: <strong>HOANG QUANG HUY</strong></p>
                <p class="text-muted">Số tài khoản: <strong>0399879222</strong></p>
                <p class="text-success fw-bold mt-3">💰 Tổng thanh toán: <%= String.format("%,.0f", total) %> VND</p>
              </div>
              <div class="modal-footer">
                <button class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                <button class="btn btn-success">Xác nhận đã thanh toán</button>
              </div>
            </div>
          </div>
        </div>

    <%
        } // end else
    %>
</div>

<script src="https://kit.fontawesome.com/a2d04b1d2f.js" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
