<%@page import="model.Book"%>
<%@page import="model.Category"%>
<%@page import="dao.BookDAO"%>
<%@page import="dao.CategoryDAO"%>
<%@page import="model.User"%>
<%@page import="java.util.*"%>
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Danh mục sách - BetaBook</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <link rel="stylesheet" href="css/style.css">
  <link rel="stylesheet" href="css/category.css">  <!-- 💡 CSS riêng -->
</head>
<body>

<!-- 🧭 Navbar -->
<nav class="navbar navbar-expand-lg" style="background-color: orange;">
  <div class="container-fluid">
      <a class="navbar-brand text-white fw-bold" href="index.jsp">📚 BetaBook</a>

      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
          <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
          <ul class="navbar-nav align-items-center">
              <li class="nav-item"><a class="nav-link text-white" href="category.jsp">Danh mục sách</a></li>

              <%
                  User user = (User) session.getAttribute("user");
                  if (user == null) {
              %>
                  <li class="nav-item"><a class="nav-link text-white" href="account/login.jsp">Đăng nhập</a></li>
                  <li class="nav-item"><a class="nav-link text-white" href="account/register.jsp">Đăng ký</a></li>
              <%
                  } else {
              %>
                  <li class="nav-item">
                      <span class="nav-link text-white fw-bold">👋 Xin chào, <%= user.getFullname() %></span>
                  </li>
                  <li class="nav-item"><a class="nav-link text-white" href="contact.jsp">Liên hệ</a></li>
                  <li class="nav-item"><a class="nav-link text-white" href="account/logout.jsp">Đăng xuất</a></li>
                  <li class="nav-item"><a class="nav-link text-white" href="cart/cart.jsp">Giỏ hàng</a></li>
              <% } %>
          </ul>
      </div>
  </div>
</nav>

<!-- 🔙 Nút quay lại -->
<div class="container">
  <a href="index.jsp" class="back-btn"><i class="fa fa-arrow-left"></i> Quay lại trang chủ</a>
</div>

<!-- 🔖 Nội dung chính -->
<div class="container my-5">
  <h2 class="text-center fw-bold text-warning mb-4">📖 Danh mục sách</h2>
  <div class="row">
    
    <!-- 🧩 Sidebar -->
    <div class="col-md-3">
      <h5 class="fw-bold mb-3">Thể loại</h5>
      <ul class="list-group shadow-sm">
        <%
          CategoryDAO cdao = new CategoryDAO();
          List<Category> cList = cdao.getAllCategories();
          for (Category c : cList) {
        %>
          <li class="list-group-item">
            <a href="category.jsp?cid=<%=c.getId()%>" class="text-decoration-none text-dark">
              <%=c.getName()%>
            </a>
          </li>
        <% } %>
      </ul>
    </div>

    <!-- 📚 Danh sách sách -->
    <div class="col-md-9">
  <div class="row">
    <%
      String cidStr = request.getParameter("cid");
      BookDAO bdao = new BookDAO();
      List<Book> books = null;

      if (cidStr != null) {
          int cid = Integer.parseInt(cidStr);
          books = bdao.getBooksByCategory(cid);
      } else {
          books = bdao.getAllBooks();
      }

      if (books != null && !books.isEmpty()) {
          for (Book b : books) {
    %>
      <div class="col-md-4 mb-4">
        <div class="card book-card shadow-sm border-0">
          <!-- 💡 Thêm liên kết sang trang chi tiết -->
          <a href="book-detail.jsp?id=<%= b.getId() %>">
            <img src="<%= b.getImage() %>" class="card-img-top" alt="<%= b.getTitle() %>">
          </a>

          <div class="card-body text-center">
            <!-- 💡 Tên sách cũng là link -->
            <h5 class="fw-bold">
              <a href="book-detail.jsp?id=<%= b.getId() %>" class="text-decoration-none text-dark">
                <%= b.getTitle() %>
              </a>
            </h5>

            <p class="text-muted mb-1">Tác giả: <%= b.getAuthor() %></p>
            <p class="fw-bold text-danger"><%=String.format("%,.0f", b.getPrice())%> VND</p>

            <form action="cart/addToCart.jsp" method="get" class="mb-2">
              <input type="hidden" name="id" value="<%= b.getId() %>">
              <input type="hidden" name="title" value="<%= b.getTitle() %>">
              <input type="hidden" name="price" value="<%= b.getPrice() %>">
              <input type="hidden" name="quantity" value="1">
              <button type="submit" class="btn btn-warning text-white w-100">
                <i class="fas fa-cart-plus"></i> Thêm vào giỏ hàng
              </button>
            </form>

            <a href="cart/buyNow.jsp?id=<%= b.getId() %>&title=<%= b.getTitle() %>&price=<%= b.getPrice() %>&quantity=1"
               class="btn btn-outline-success w-100">
              <i class="fas fa-bolt"></i> Mua ngay
            </a>
          </div>
        </div>
      </div>
    <%
          }
      } else {
    %>
      <p class="text-muted text-center mt-4">Không có sách trong danh mục này.</p>
    <% } %>
  </div>
</div>

  </div>
</div>

<!-- 🔸 Footer -->
<footer class="text-center text-white py-4 mt-5" style="background-color: orange;">
  <div class="container">
      <h5 class="fw-bold mb-3">📚 BetaBook</h5>
      <p class="mb-4">Nơi tri thức kết nối cảm hứng – Cùng bạn khám phá thế giới qua từng trang sách</p>
      <div class="mb-3">
          <a href="#" class="text-white mx-2 fs-4"><i class="fab fa-facebook"></i></a>
          <a href="#" class="text-white mx-2 fs-4"><i class="fab fa-instagram"></i></a>
          <a href="#" class="text-white mx-2 fs-4"><i class="fab fa-youtube"></i></a>
          <a href="#" class="text-white mx-2 fs-4"><i class="fab fa-tiktok"></i></a>
          <a href="#" class="text-white mx-2 fs-4"><i class="fas fa-comment-dots"></i></a>
      </div>
      <p class="small mb-0">© 2025 BetaBook. All rights reserved.</p>
  </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
