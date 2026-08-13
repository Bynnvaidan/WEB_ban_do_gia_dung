<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<%-- ĐOẠN MÃ CHỐNG CACHE: Đảm bảo trình duyệt luôn tải dữ liệu mới từ Server --%>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Online Entertainment</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">OE ENTERTAINMENT</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Trang Chủ</a></li>
                <c:if test="${not empty sessionScope.currentUser}">
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/favorite-list">Phim Yêu Thích</a></li>
                    <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/account/profile">Tài Khoản</a></li>
                </c:if>
            </ul>
            <ul class="navbar-nav">
                <c:choose>
                    <c:when test="${not empty sessionScope.currentUser}">
                        <span class="navbar-text text-white me-3">Xin chào, ${sessionScope.currentUser.fullname}</span>
                        <c:if test="${sessionScope.currentUser.admin}">
                            <li class="nav-item me-2"><a class="btn btn-outline-light btn-sm" href="${pageContext.request.contextPath}/admin/video">Quản Trị</a></li>
                        </c:if>
                        <li class="nav-item"><a class="btn btn-danger btn-sm" href="${pageContext.request.contextPath}/logout">Đăng Xuất</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item me-2"><a class="btn btn-primary btn-sm" href="${pageContext.request.contextPath}/login">Đăng Nhập</a></li>
                        <li class="nav-item"><a class="btn btn-success btn-sm" href="${pageContext.request.contextPath}/register">Đăng Ký</a></li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <h3 class="mb-4 text-secondary">TIỂU PHẨM NỔI BẬT</h3>
    <div class="row">
        <c:forEach var="item" items="${videos}">

            <%-- ĐOẠN XỬ LÝ LINK YOUTUBE THÀNH ẢNH THUMBNAIL --%>
            <c:set var="posterUrl" value="${item.poster}" />
            <c:if test="${fn:contains(posterUrl, 'watch?v=')}">
                <%-- Trích xuất ID Video nằm sau cụm 'v=' --%>
                <c:set var="videoId" value="${fn:substringAfter(posterUrl, 'v=')}" />
                <%-- Loại bỏ bớt tham số danh sách phát phụ trợ nếu có như &list=... --%>
                <c:if test="${fn:contains(videoId, '&')}">
                    <c:set var="videoId" value="${fn:substringBefore(videoId, '&')}" />
                </c:if>
                <%-- Tái cấu trúc lại thành link ảnh chất lượng cao của YouTube --%>
                <c:set var="posterUrl" value="https://img.youtube.com/vi/${videoId}/maxresdefault.jpg" />
            </c:if>

            <div class="col-md-4 mb-4">
                <div class="card h-100 shadow-sm border-0">
                    <%-- Thay src="${item.poster}" bằng biến posterUrl đã xử lý ở trên --%>
                    <img src="${posterUrl}" class="card-img-top" style="height: 200px; object-fit: cover;" alt="${item.title}">
                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title text-truncate">${item.title}</h5>
                        <p class="text-muted small">Lượt xem: <strong class="text-danger">${item.views}</strong></p>
                        <div class="mt-auto">
                            <%-- Đường dẫn khớp với @WebServlet("/video/*") --%>
                            <a href="${pageContext.request.contextPath}/video/${item.id}" class="btn btn-dark btn-sm w-100">Chi Tiết</a>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>