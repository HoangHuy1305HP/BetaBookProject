<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    response.setContentType("text/html; charset=UTF-8");
%>

<%@ page import="dao.BookDAO, model.Book" %>
<!DOCTYPE html>

<html>
<head>
    <meta charset="UTF-8">
    <title>Chỉnh sửa sách</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light p-4">

<%
    BookDAO dao = new BookDAO();
    String idStr = request.getParameter("id");
    Book b = null;
    if (idStr != null) {
        b = dao.getBookById(Integer.parseInt(idStr));
    }

    if (request.getParameter("title") != null) {
        b.setTitle(request.getParameter("title"));
        b.setAuthor(request.getParameter("author"));
        b.setPrice(Double.parseDouble(request.getParameter("price")));
        b.setImage(request.getParameter("image"));
        b.setCategoryId(Integer.parseInt(request.getParameter("category_id")));
        b.setQuantity(Integer.parseInt(request.getParameter("quantity")));

        boolean ok = dao.updateBook(b);
        if (ok) {
            response.sendRedirect("dashboard.jsp");
            return;
        } else {
            out.print("<div class='alert alert-danger text-center'>❌ Cập nhật thất bại!</div>");
        }
    }
%>

<div class="container">
    <h3 class="text-center text-primary mb-4">Chỉnh sửa sách</h3>
    <form method="post" class="card p-4 shadow">
        <input type="hidden" name="id" value="<%= b.getId() %>">
        <div class="mb-3">
            <label class="form-label">Tên sách</label>
            <input type="text" name="title" value="<%= b.getTitle() %>" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Tác giả</label>
            <input type="text" name="author" value="<%= b.getAuthor() %>" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Giá</label>
            <input type="number" step="0.01" name="price" value="<%= b.getPrice() %>" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Ảnh (URL)</label>
            <input type="text" name="image" value="<%= b.getImage() %>" class="form-control">
        </div>
        <div class="mb-3">
            <label class="form-label">Danh mục ID</label>
            <input type="number" name="category_id" value="<%= b.getCategoryId() %>" class="form-control">
        </div>
        <div class="mb-3">
            <label class="form-label">Số lượng</label>
            <input type="number" name="quantity" value="<%= b.getQuantity() %>" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-success w-100">Lưu thay đổi</button>
    </form>
    <div class="text-center mt-3">
        <a href="dashboard.jsp" class="btn btn-secondary">⬅ Quay lại</a>
    </div>
</div>

</body>
</html>
