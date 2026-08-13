<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${video.title} - Chi Tiết Video</title>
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

    <%-- TỰ ĐỘNG CHUYỂN LINK YOUTUBE SANG LINK EMBED ĐỂ COI ĐƯỢC VIDEO --%>
    <c:set var="embedUrl" value="" />
    <c:if test="${not empty video.poster && fn:contains(video.poster, 'v=')}">
        <c:set var="vId" value="${fn:substringAfter(video.poster, 'v=')}" />
        <c:if test="${fn:contains(vId, '&')}">
            <c:set var="vId" value="${fn:substringBefore(vId, '&')}" />
        </c:if>
        <%-- 🔥 ĐÃ SỬA: Thêm tham số bắt buộc ?enablejsapi=1&autoplay=1 để kích hoạt API điều khiển tự động chạy --%>
        <c:set var="embedUrl" value="https://www.youtube.com/embed/${vId}?enablejsapi=1&autoplay=1" />
    </c:if>

    <div class="row">
        <div class="col-md-8 mb-4">
            <c:choose>
                <c:when test="${not empty embedUrl}">
                    <div class="ratio ratio-16x9 shadow rounded overflow-hidden bg-black">
                        <%-- 🔥 ĐÃ SỬA: Thêm thuộc tính id="player" vào iframe để JavaScript có thể tìm và nghe sự kiện --%>
                        <iframe id="player" src="${embedUrl}" title="YouTube video player" frameborder="0"
                                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
                                allowfullscreen></iframe>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-warning text-center">Đường dẫn video không đúng định dạng YouTube hoặc trống!</div>
                </c:otherwise>
            </c:choose>

            <h3 class="mt-3 text-dark fw-bold">${video.title}</h3>
            <p class="text-muted small">
                👁️ Lượt xem: <span class="badge bg-secondary">${video.views}</span> |
                👍 Lượt thích: <span class="badge bg-danger">${likeCount}</span>
            </p>
            <hr>
            <h5 class="fw-bold text-secondary">Nội dung / Mô tả:</h5>
            <p class="text-dark bg-white p-3 rounded border shadow-sm" style="white-space: pre-line;">${video.description}</p>
        </div>

        <div class="col-md-4">

            <%-- Hiển thị thông báo khi thực hiện Chia sẻ thành công/thất bại --%>
            <c:if test="${not empty sessionScope.message}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    📣 ${sessionScope.message}
                    <c:remove var="message" scope="session"/>
                </div>
            </c:if>

            <div class="card p-4 shadow-sm border-0 rounded">
                <h5 class="card-title fw-bold text-center mb-3">TƯƠNG TÁC</h5>

                <form action="${pageContext.request.contextPath}/video/${video.id}" method="post" class="mb-3">
                    <input type="hidden" name="action" value="like">
                    <input type="hidden" name="videoId" value="${video.id}">
                    <button type="submit" class="btn ${isLiked ? 'btn-danger' : 'btn-outline-danger'} w-100 py-2 fw-bold">
                        ${isLiked ? '💔 BỎ THÍCH VIDEO' : '❤️ THÍCH VIDEO'}
                    </button>
                </form>

                <hr>

                <form action="${pageContext.request.contextPath}/video/${video.id}" method="post">
                    <input type="hidden" name="action" value="share">
                    <input type="hidden" name="videoId" value="${video.id}">
                    <div class="mb-3">
                        <label class="form-label fw-bold small text-muted">Gửi video này cho bạn bè qua Email:</label>
                        <input type="email" name="email" class="form-control" placeholder="example@gmail.com" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 py-2 fw-bold">✉️ GỬI EMAIL CHIA SẺ</button>
                </form>

                <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-secondary w-100 mt-4 fw-bold">← QUAY LẠI TRANG CHỦ</a>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script src="https://www.youtube.com/iframe_api"></script>
<script>
    var player;

    // Hàm tự động gọi khi thư viện YouTube API nạp thành công
    function onYouTubeIframeAPIReady() {
        var iframeElement = document.getElementById('player');
        if (iframeElement) {
            player = new YT.Player('player', {
                events: {
                    'onStateChange': onPlayerStateChange
                }
            });
        }
    }

    // Hàm theo dõi trạng thái đầu phát video chuyển động
    function onPlayerStateChange(event) {
        // YT.PlayerState.ENDED ứng với mã số 0 tức là video kết thúc hoàn toàn
        if (event.data == YT.PlayerState.ENDED) {
            console.log("Phát hiện xem hết video! Chuẩn bị chuyển trang...");

            // Lấy ID video kế tiếp từ thuộc tính do VideoDetailServlet gửi sang
            var nextId = "${nextVideoId}";

            if (nextId && nextId.trim() !== "") {
                // Tự động chuyển hướng URL qua bài mới
                window.location.href = "${pageContext.request.contextPath}/video/" + nextId;
            } else {
                // Nếu hết danh sách, quay lại trang chủ
                window.location.href = "${pageContext.request.contextPath}/home";
            }
        }
    }
</script>
</body>
</html>