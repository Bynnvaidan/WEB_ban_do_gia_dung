<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Báo Cáo Thống Kê - Trung Tâm Quản Trị</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-danger mb-4 shadow">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/home">🛡️ OE ADMIN CENTER</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Xem Trang Chủ</a></li>
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/admin/reports">Báo Cáo Thống Kê</a></li>
            </ul>
            <span class="navbar-text text-white">Chào sếp, ${sessionScope.currentUser.fullname}</span>
        </div>
    </div>
</nav>

<div class="container">
    <div class="card shadow-sm border-0 rounded p-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="text-danger fw-bold m-0">THỐNG KÊ LƯỢT THÍCH VIDEO</h3>
            <button class="btn btn-sm btn-outline-secondary" onclick="window.location.reload();">🔄 Làm mới dữ liệu</button>
        </div>

        <div class="table-responsive">
            <table class="table table-hover table-striped align-middle border text-center">
                <thead class="table-dark text-uppercase small">
                    <tr>
                        <th scope="col" style="width: 10%">Mã Phim</th>
                        <th scope="col" class="text-start" style="width: 40%">Tiêu Đề Video</th>
                        <th scope="col" style="width: 15%">Tổng Lượt Thích</th>
                        <th scope="col" style="width: 17%">Ngày Thích Mới Nhất</th>
                        <th scope="col" style="width: 17%">Ngày Thích Cũ Nhất</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty favReports}">
                            <c:forEach var="report" items="${favReports}">
                                <tr>
                                   <td class="fw-bold text-secondary">${report.videoid}</td>
                                    <td class="text-start text-truncate fw-semibold" style="max-width: 350px;">${report.title}</td>
                                    <td>
                                        <span class="badge ${report.likeCount > 0 ? 'bg-danger' : 'bg-secondary'} px-3 py-2 fs-6">
                                            ${report.likeCount} 👍
                                        </span>
                                    </td>
                                    <td class="text-muted">
                                        <c:choose>
                                            <c:when test="${not empty report.newestDate}">
                                                <fmt:formatDate value="${report.newestDate}" pattern="dd/MM/yyyy"/>
                                            </c:when>
                                            <c:otherwise>---</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-muted">
                                        <c:choose>
                                            <c:when test="${not empty report.oldestDate}">
                                                <fmt:formatDate value="${report.oldestDate}" pattern="dd/MM/yyyy"/>
                                            </c:when>
                                            <c:otherwise>---</c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="5" class="text-center text-muted py-4">Không có dữ liệu báo cáo hiển thị!</td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>