<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Đăng Ký</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-dark d-flex align-items-center" style="height: 100vh;">
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <div class="card p-4 shadow-lg border-0">
                <h4 class="text-center mb-3 fw-bold text-success">ĐĂNG KÝ TÀI KHOẢN</h4>

                <%-- SỬA Ở ĐÂY: Logic hiển thị thông báo thông minh --%>
                <c:if test="${not empty message}">
                    <div class="alert ${message.contains('thành công') ? 'alert-success' : 'alert-danger'} p-2 text-center small fw-bold">
                        ${message}
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/register" method="post">
                    <div class="mb-2"><label class="form-label small fw-bold text-muted">Tên đăng nhập (ID):</label><input type="text" name="id" class="form-control" required></div>
                    <div class="mb-2"><label class="form-label small fw-bold text-muted">Mật khẩu:</label><input type="password" name="password" class="form-control" required></div>
                    <div class="mb-2"><label class="form-label small fw-bold text-muted">Họ và tên:</label><input type="text" name="fullname" class="form-control" required></div>
                    <div class="mb-3"><label class="form-label small fw-bold text-muted">Địa chỉ Email:</label><input type="email" name="email" class="form-control" required></div>
                    <button type="submit" class="btn btn-success w-100 fw-bold mb-2">ĐĂNG KÝ NGAY</button>
                    <div class="text-center small"><a href="${pageContext.request.contextPath}/login" class="text-secondary text-decoration-none">Đã có tài khoản? Đăng nhập</a></div>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>