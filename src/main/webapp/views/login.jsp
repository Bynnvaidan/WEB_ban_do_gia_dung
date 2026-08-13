<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng Nhập Hệ Thống</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark d-flex align-items-center" style="height: 100vh;">
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <div class="card p-4 shadow-lg border-0">
                <h4 class="text-center mb-3 fw-bold text-primary">ĐĂNG NHẬP</h4>

                <c:if test="${not empty message}">
                    <div class="alert alert-danger p-2 text-center small">${message}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="mb-3">
                        <label class="form-label text-muted small fw-bold">Tên đăng nhập (ID):</label>
                        <input type="text" name="id" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label text-muted small fw-bold">Mật khẩu:</label>
                        <input type="password" name="password" class="form-control" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 fw-bold mb-2">ĐĂNG NHẬP</button>

                    <div class="d-flex justify-content-between small">
                        <a href="${pageContext.request.contextPath}/register" class="text-decoration-none text-success">Đăng ký tài khoản</a>
                        <a href="${pageContext.request.contextPath}/forgot-password" class="text-decoration-none text-secondary">Quên mật khẩu?</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>