<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, dao.UserDAO" %>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng nhập - BetaBook</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../css/style.css">
</head>
<body class="bg-light">

<%
    // ⚙️ Xử lý login trước khi render HTML để tránh lỗi header already sent
    request.setCharacterEncoding("UTF-8");
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    if (username != null && password != null) {
        UserDAO dao = new UserDAO();
        User user = dao.checkLogin(username, password);

        if (user != null) {
            session.setAttribute("user", user);

            // ✅ Phân quyền (đã sửa để dùng context path, tránh lỗi 404)
            if ("admin".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            } else {
                response.sendRedirect(request.getContextPath() + "/index.jsp");
            }
            return; // Dừng ở đây, không render HTML tiếp theo
        } else {
            request.setAttribute("loginError", "Sai tên đăng nhập hoặc mật khẩu!");
        }
    }
%>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow p-4">
                <h3 class="text-center text-warning mb-4">Đăng nhập tài khoản</h3>

                <% if (request.getAttribute("loginError") != null) { %>
                    <div class="alert alert-danger text-center">
                        <%= request.getAttribute("loginError") %>
                    </div>
                <% } %>

                <!-- ✅ form cũng đã chuẩn -->
                <form action="<%=request.getContextPath()%>/account/login.jsp" method="post">
                    <div class="mb-3">
                        <label class="form-label">Tên đăng nhập</label>
                        <input type="text" name="username" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Mật khẩu</label>
                        <input type="password" name="password" class="form-control" required>
                    </div>
                    <button type="submit" class="btn btn-warning w-100 text-white">Đăng nhập</button>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>
