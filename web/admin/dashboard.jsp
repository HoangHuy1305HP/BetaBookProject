<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.User, model.Book, dao.BookDAO" %>
<%
    request.setCharacterEncoding("UTF-8");
    response.setContentType("text/html; charset=UTF-8");
%>

<html>
<head>
    <meta charset="UTF-8">
    <title>Trang quản trị - BetaBook</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
</head>
<body class="bg-light">

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"admin".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("../account/login.jsp");

        return;
    }
%>

<!-- 🔹 Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
  <div class="container">
    <a class="navbar-brand fw-bold text-warning" href="#">📚 BetaBook Admin</a>
    <div>
        <span class="text-light me-3">Xin chào, <b><%= user.getFullname() %></b></span>
        <a href="<%= request.getContextPath() %>/account/logout.jsp" style="color:white;float:right;">Đăng xuất</a>

    </div>
  </div>
</nav>

<div class="container my-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="fw-bold text-primary mb-0">Danh sách sách</h3>
        <a href="addBook.jsp" class="btn btn-success">
            <i class="bi bi-plus-lg"></i> Thêm sách mới
        </a>
    </div>

    <%
        BookDAO dao = new BookDAO();
        List<Book> list = dao.getAllBooks();
        if (list == null || list.isEmpty()) {
    %>
        <div class="alert alert-warning text-center">⚠️ Chưa có sách nào trong cơ sở dữ liệu!</div>
    <%
        } else {
    %>

    <div class="card shadow-sm">
        <div class="card-body p-0">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-dark">
                    <tr class="text-center">
                        <th>ID</th>
                        <th>Ảnh</th>
                        <th>Tên sách</th>
                        <th>Tác giả</th>
                        <th>Giá</th>
                        <th>Danh mục</th>
                        <th>Số lượng</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Book b : list) {
                    %>
                    <tr class="text-center">
                        <td><%= b.getId() %></td>
                        <td>
                            <img src="<%= (b.getImage() == null || b.getImage().isEmpty()) ? "../img/no-image.png" : b.getImage() %>" 
                                 alt="Ảnh" width="50" height="65" class="rounded shadow-sm">
                        </td>
                        <td class="text-start"><%= b.getTitle() %></td>
                        <td><%= b.getAuthor() %></td>
                        <td><%= String.format("%,.0f", b.getPrice()) %> ₫</td>
                        <td><%= b.getCategoryId() %></td>
                        <td><%= b.getQuantity() %></td>
                        <td>
                            <a href="editBook.jsp?id=<%= b.getId() %>" class="btn btn-sm btn-warning me-1">
                                <i class="bi bi-pencil-square"></i> Sửa
                            </a>
                            <a href="deleteBook.jsp?id=<%= b.getId() %>" 
                               onclick="return confirm('Bạn có chắc muốn xóa sách này không?')" 
                               class="btn btn-sm btn-danger">
                                <i class="bi bi-trash3"></i> Xóa
                            </a>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
    <% } %>
</div>

</body>
</html>
