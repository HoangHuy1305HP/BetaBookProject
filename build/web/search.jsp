<%@page import="java.util.*"%>
<%@page import="model.Book"%>
<%@page import="dao.BookDAO"%>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Kết quả tìm kiếm - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- 👉 Link đến file CSS riêng -->
    <link rel="stylesheet" href="./css/search.css">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark">
  <div class="container-fluid">
      <a class="navbar-brand text-white fw-bold" href="index.jsp">📚 BetaBook</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
          <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
          <ul class="navbar-nav align-items-center">
              <li class="nav-item"><a class="nav-link text-white" href="category.jsp">Danh mục</a></li>
              <li class="nav-item"><a class="nav-link text-white" href="contact.jsp">Liên hệ</a></li>
              <li class="nav-item"><a class="nav-link text-white" href="cart/cart.jsp"><i class="fas fa-shopping-cart me-1"></i>Giỏ hàng</a></li>
          </ul>
      </div>
  </div>
</nav>

<!-- Nội dung -->
<div class="container my-5">
    <h3 class="text-center text-warning mb-4">🔍 Kết quả tìm kiếm</h3>

    <%
        String keyword = request.getParameter("keyword");
        BookDAO dao = new BookDAO();
        List<Book> result = dao.searchBooks(keyword);
    %>

    <% if (result != null && !result.isEmpty()) { %>
        <div class="row">
        <% for (Book b : result) { %>
            <div class="col-md-4 col-lg-3 mb-4">
                <div class="card h-100">
                    <a href="book-detail.jsp?id=<%= b.getId() %>">
                        <img src="<%= b.getImage() %>" class="card-img-top" alt="<%= b.getTitle() %>">
                    </a>
                    <div class="card-body text-center d-flex flex-column">
                        <h5 class="fw-bold">
                            <a href="book-detail.jsp?id=<%= b.getId() %>" class="text-decoration-none text-dark">
                                <%= b.getTitle() %>
                            </a>
                        </h5>
                        <p class="text-muted mb-1">Tác giả: <%= b.getAuthor() %></p>
                        <p class="fw-bold text-danger mb-3"><%= String.format("%,.0f", b.getPrice()) %>₫</p>
                        
                        <form action="cart/addToCart.jsp" method="get" class="mt-auto">
                            <input type="hidden" name="id" value="<%= b.getId() %>">
                            <input type="hidden" name="title" value="<%= b.getTitle() %>">
                            <input type="hidden" name="price" value="<%= b.getPrice() %>">
                            <input type="hidden" name="quantity" value="1">

                            <button class="btn btn-warning text-white w-100 mb-2">
                                <i class="fas fa-cart-plus"></i> Thêm vào giỏ
                            </button>
                            <a href="cart/buyNow.jsp?id=<%= b.getId() %>&title=<%= b.getTitle() %>&price=<%= b.getPrice() %>&quantity=1"
                               class="btn btn-outline-success w-100">
                               <i class="fas fa-bolt"></i> Mua ngay
                            </a>
                        </form>
                    </div>
                </div>
            </div>
        <% } %>
        </div>
    <% } else { %>
        <div class="no-result">
            <h5 class="text-muted mb-3">Không tìm thấy kết quả cho:</h5>
            <p class="fw-bold text-warning">"<%= keyword %>"</p>
        </div>
    <% } %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
