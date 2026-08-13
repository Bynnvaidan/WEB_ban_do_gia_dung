<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quên Mật Khẩu</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark d-flex align-items-center" style="height: 100vh;">
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <div class="card p-4 shadow-lg border-0">
                <h5 class="text-center mb-3 fw-bold text-warning">KHÔI PHỤC MẬT KHẨU</h5>

                <c:if test="${not empty message}">
                    <div class="alert alert-info p-2 text-center small fw-bold">${message}</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/forgot-password" method="post">
                    <div class="mb-3">
                        <label class="form-label text-muted small fw-bold">Nhập ID tài khoản:</label>
                        <input type="text" name="id" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label text-muted small fw-bold">Nhập Email đăng ký:</label>
                        <input type="email" name="email" class="form-control" required>
                    </div>
                    <button type="submit" class="btn btn-warning text-white w-100 fw-bold mb-2">TÌM LẠI MẬT KHẨU</button>
                    <div class="text-center small">
                        <a href="${pageContext.request.contextPath}/login" class="text-decoration-none text-secondary">← Quay lại đăng nhập</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>