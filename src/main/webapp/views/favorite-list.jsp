<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %> <%-- Bổ sung thư viện hàm để xử lý cắt chuỗi --%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Yêu Thích</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">OE ENTERTAINMENT</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/home">Trang Chủ</a></li>
                <li class="nav-item"><a class="nav-link active" href="${pageContext.request.contextPath}/favorite-list">Phim Yêu Thích</a></li>
                <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/account/profile">Tài Khoản</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <h3 class="mb-4 text-secondary text-uppercase fw-bold">Tiểu Phẩm Bạn Đã Thích</h3>
    <div class="row">
        <c:choose>
            <c:when test="${empty favList}">
                <div class="col-12 text-center py-5">
                    <p class="text-muted fs-5">Bạn chưa bấm thích tiểu phẩm nào!</p>
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-dark btn-sm">Quay lại trang chủ để xem</a>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach var="item" items="${favList}">

                    <%-- 🔥 ĐÃ BỔ SUNG: LOGIC TỰ ĐỘNG CHUYỂN LINK YOUTUBE THÀNH HÌNH ẢNH THUMBNAIL SẮC NÉT --%>
                    <c:set var="imgUrl" value="${pageContext.request.contextPath}/assets/images/default-thumbnail.jpg" />
                    <c:if test="${not empty item.video.poster && fn:contains(item.video.poster, 'v=')}">
                        <c:set var="vId" value="${fn:substringAfter(item.video.poster, 'v=')}" />
                        <c:if test="${fn:contains(vId, '&')}">
                            <c:set var="vId" value="${fn:substringBefore(vId, '&')}" />
                        </c:if>
                        <c:set var="imgUrl" value="https://img.youtube.com/vi/${vId}/hqdefault.jpg" />
                    </c:if>

                    <div class="col-md-3 mb-4">
                        <div class="card h-100 shadow-sm border-0 rounded overflow-hidden">
                            <%-- Thay thế src cũ bằng biến imgUrl đã qua xử lý lọc mã ảnh --%>
                            <img src="${imgUrl}" class="card-img-top" style="height: 160px; object-fit: cover;" alt="${item.video.title}">
                            <div class="card-body d-flex flex-column justify-content-between">
                                <h6 class="card-title fw-bold text-dark text-truncate" title="${item.video.title}">${item.video.title}</h6>
                                <p class="text-muted small mb-3">Đã thích ngày: <br><strong class="text-success">${item.likeDate}</strong></p>
                                <a href="${pageContext.request.contextPath}/video/${item.video.id}" class="btn btn-danger btn-sm w-100 fw-bold">Xem Lại</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>
</div>
</body>
</html>