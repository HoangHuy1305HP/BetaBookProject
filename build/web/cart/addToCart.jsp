<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Book" %>

<%
    // Lấy tham số từ request
    String idStr = request.getParameter("id");
    String title = request.getParameter("title");
    String priceStr = request.getParameter("price");
    String quantityStr = request.getParameter("quantity");

    // Kiểm tra thiếu dữ liệu
    if (idStr == null || priceStr == null || quantityStr == null || title == null) {
        out.println("<script>alert('Thiếu thông tin sản phẩm!'); window.location='../index.jsp';</script>");
        return;
    }

    // Chuyển đổi dữ liệu
    int id = 0;
    double price = 0;
    int quantity = 1;

    try {
        id = Integer.parseInt(idStr);
        price = Double.parseDouble(priceStr);
        quantity = Integer.parseInt(quantityStr);
    } catch (NumberFormatException e) {
        out.println("<script>alert('Dữ liệu sản phẩm không hợp lệ!'); window.location='../index.jsp';</script>");
        return;
    }

    // Lấy giỏ hàng hiện tại từ session
    List<Book> cart = (List<Book>) session.getAttribute("cart");
    if (cart == null) {
        cart = new ArrayList<>();
    }

    // Kiểm tra xem sách đã tồn tại trong giỏ chưa
    boolean exists = false;
    for (Book b : cart) {
        if (b.getId() == id) {
            b.setQuantity(b.getQuantity() + quantity);
            exists = true;
            break;
        }
    }

    // Nếu chưa có thì thêm mới
    if (!exists) {
        Book item = new Book();
        item.setId(id);
        item.setTitle(title);
        item.setPrice(price);
        item.setQuantity(quantity);
        cart.add(item);
    }

    // Cập nhật giỏ hàng vào session
    session.setAttribute("cart", cart);

    // Quay lại giỏ hàng
    response.sendRedirect("cart.jsp");
%>
