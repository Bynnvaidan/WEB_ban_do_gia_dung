<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tài Khoản Của Tôi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">OE ENTERTAINMENT</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Trang Chủ</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/favorite-list">Phim Yêu Thích</a></li>
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/account/profile">Tài Khoản</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-primary text-white fw-bold text-center">THAY ĐỔI THÔNG TIN CÁ NHÂN</div>
                <div class="card-body p-4">
                    <c:if test="${not empty message}">
                        <div class="alert ${message.contains('Lỗi') ? 'alert-danger' : 'alert-success'} py-2 text-center small fw-bold">
                            ${message}
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/account/profile" method="post">
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Tên tài khoản (ID):</label>
                            <input type="text" class="form-control bg-light" value="${sessionScope.currentUser.id}" disabled>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Họ và tên hiển thị:</label>
                            <input type="text" name="fullname" class="form-control" value="${sessionScope.currentUser.fullname}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-muted">Địa chỉ Email:</label>
                            <input type="email" name="email" class="form-control" value="${sessionScope.currentUser.email}" required>
                        </div>

                        <hr> <div class="mb-3">
                            <label class="form-label small fw-bold text-danger">Mật khẩu hiện tại (Để xác nhận):</label>
                            <input type="password" name="oldPassword" class="form-control" required autocomplete="off">
                        </div>
                        <div class="mb-3">
                            <label class="form-label small fw-bold text-success">Mật khẩu mới:</label>
                            <input type="password" name="newPassword" class="form-control" placeholder="Để trống nếu không muốn đổi" autocomplete="off">
                        </div>
                        <div class="mb-4">
                            <label class="form-label small fw-bold text-success">Xác nhận mật khẩu mới:</label>
                            <input type="password" name="confirmPassword" class="form-control" autocomplete="off">
                        </div>

                        <button type="submit" class="btn btn-primary w-100 fw-bold">CẬP NHẬT THÔNG TIN</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>