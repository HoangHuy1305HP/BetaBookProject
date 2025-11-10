<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="dao.BookDAO, model.Book" %>

<%
    request.setCharacterEncoding("UTF-8");
    response.setCharacterEncoding("UTF-8");

    // ✅ Xử lý thêm sách trước khi hiển thị form
    String title = request.getParameter("title");
    
    if (title != null && !title.trim().isEmpty()) {
        Book b = new Book();
        b.setTitle(title);
        b.setAuthor(request.getParameter("author"));
        b.setPrice(Double.parseDouble(request.getParameter("price")));
        b.setImage(request.getParameter("image"));
        b.setQuantity(Integer.parseInt(request.getParameter("quantity")));

        String catId = request.getParameter("category_id");
        b.setCategoryId((catId != null && !catId.isEmpty()) ? Integer.parseInt(catId) : 0);

        BookDAO dao = new BookDAO();
        boolean ok = dao.addBook(b);

        if (ok) {
            // ✅ Chuyển hướng lại dashboard nếu thêm thành công
            response.sendRedirect("dashboard.jsp");
            return;
        } else {
            request.setAttribute("errorMsg", "❌ Lỗi khi thêm sách!");
        }
    }
%>

<html>
<head>
    <title>Thêm sách mới</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light p-4">

<div class="container">
    <h3 class="text-center text-primary mb-4">Thêm sách mới</h3>

    <% if (request.getAttribute("errorMsg") != null) { %>
        <div class="alert alert-danger text-center"><%= request.getAttribute("errorMsg") %></div>
    <% } %>

    <form method="post" action="addBook.jsp" class="card p-4 shadow">
        <div class="mb-3">
            <label class="form-label">Tên sách</label>
            <input type="text" name="title" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Tác giả</label>
            <input type="text" name="author" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Giá</label>
            <input type="number" step="0.01" name="price" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Ảnh (URL)</label>
            <input type="text" name="image" class="form-control">
        </div>
        <div class="mb-3">
            <label class="form-label">Danh mục ID</label>
            <input type="number" name="category_id" class="form-control">
        </div>
        <div class="mb-3">
            <label class="form-label">Số lượng</label>
            <input type="number" name="quantity" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-success w-100">Thêm sách</button>
    </form>

    <div class="text-center mt-3">
        <a href="dashboard.jsp" class="btn btn-secondary">⬅ Quay lại</a>
    </div>
</div>

</body>
</html>
