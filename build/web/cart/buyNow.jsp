<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>

<%
    // Lấy thông tin sách từ request
    int id = Integer.parseInt(request.getParameter("id"));
    String title = request.getParameter("title");
    double price = Double.parseDouble(request.getParameter("price"));
    int quantity = Integer.parseInt(request.getParameter("quantity"));

    // Lưu vào session để sau đăng nhập vẫn còn
    session.setAttribute("buyNowId", id);
    session.setAttribute("buyNowTitle", title);
    session.setAttribute("buyNowPrice", price);
    session.setAttribute("buyNowQuantity", quantity);

    // Kiểm tra đăng nhập
    User user = (User) session.getAttribute("user");
    if (user == null) {
        // Ghi nhớ đường dẫn cần quay lại
        session.setAttribute("redirectAfterLogin", "checkout.jsp");
        response.sendRedirect("../account/login.jsp?msg=login_required");
        return;
    }

    // Nếu đã đăng nhập thì đến trang thanh toán
    response.sendRedirect("checkout.jsp");
%>

