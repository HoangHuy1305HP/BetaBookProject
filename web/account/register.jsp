<%@page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="dao.UserDAO"%>
<%@page import="model.User"%>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng ký tài khoản - BetaBook</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="../css/style.css">

</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow p-4">
                <h3 class="text-center text-warning mb-4">Đăng ký tài khoản</h3>

                <form action="register.jsp" method="post">
                    <div class="mb-3">
                        <label class="form-label">Tên đăng nhập</label>
                        <input type="text" name="username" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Mật khẩu</label>
                        <input type="password" name="password" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Họ và tên</label>
                        <input type="text" name="fullname" class="form-control">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email</label>
                        <input type="email" name="email" class="form-control">
                    </div>
                    <button type="submit" class="btn btn-warning w-100 text-white">Đăng ký</button>
                </form>

                <%
                    String username = request.getParameter("username");
                    String password = request.getParameter("password");
                    String fullname = request.getParameter("fullname");
                    String email = request.getParameter("email");

                    if (username != null && password != null) {
                        UserDAO dao = new UserDAO();
                        if (dao.checkUserExists(username)) {
                            out.print("<div class='alert alert-danger mt-3'>Tên đăng nhập đã tồn tại!</div>");
                        } else {
                            User user = new User();
user.setUsername(username);
user.setPassword(password);
user.setFullname(fullname);
user.setEmail(email);

                            if (dao.registerUser(user)) {
                                out.print("<div class='alert alert-success mt-3'>Đăng ký thành công! <a href='login.jsp'>Đăng nhập ngay</a></div>");
                            } else {
                                out.print("<div class='alert alert-danger mt-3'>Có lỗi xảy ra, vui lòng thử lại!</div>");
                            }
                        }
                    }
                %>
            </div>
        </div>
    </div>
</div>

</body>
</html>

