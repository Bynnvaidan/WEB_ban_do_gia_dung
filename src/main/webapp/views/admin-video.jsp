<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin - Quản Lý Video</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="p-4 bg-light">

<div class="container-fluid">
    <div class="row">
        <div class="col-md-3 mb-4">
            <div class="list-group shadow-sm border-0 fw-bold">
                <a href="${pageContext.request.contextPath}/admin/video" class="list-group-item list-group-item-action active">Quản Lý Video</a>
                <a href="${pageContext.request.contextPath}/admin/reports" class="list-group-item list-group-item-action">Báo Cáo Thống Kê</a>
                <a href="${pageContext.request.contextPath}/home" class="list-group-item list-group-item-action list-group-item-dark">← Về Trang Chủ</a>
            </div>
        </div>

        <div class="col-md-9">
            <div class="card mb-4 shadow-sm border-0">
                <div class="card-header bg-dark text-white fw-bold">FORM THÔNG TIN VIDEO</div>
                <div class="card-body p-4">
                    <form method="post">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Mã Video (ID):</label>
                                <input type="text" name="id" value="${formVideo.id}" class="form-control" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Tiêu đề (Title):</label>
                                <input type="text" name="title" value="${formVideo.title}" class="form-control" required>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Poster URL:</label>
                                <input type="text" name="poster" value="${formVideo.poster}" class="form-control">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Lượt xem:</label>
                                <input type="number" name="views" value="${formVideo.views != null ? formVideo.views : 0}" class="form-control">
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-bold">Mô tả chi tiết:</label>
                            <textarea name="description" class="form-control" rows="2">${formVideo.description}</textarea>
                        </div>

                        <div class="mb-4 form-check">
                            <input type="checkbox" name="active" class="form-check-input" id="active"
                                   ${formVideo.id == null || formVideo.active ? 'checked' : ''}>
                            <label class="form-check-label text-success fw-bold" for="active">
                                Hiển thị công khai (Active)
                            </label>
                        </div>

                        <div>
                            <button type="submit" formaction="${pageContext.request.contextPath}/admin/video/create" class="btn btn-success btn-sm px-3 fw-bold">Thêm</button>
                            <button type="submit" formaction="${pageContext.request.contextPath}/admin/video/update" class="btn btn-primary btn-sm px-3 fw-bold">Cập Nhật</button>
                            <button type="submit" formaction="${pageContext.request.contextPath}/admin/video/delete" class="btn btn-danger btn-sm px-3 fw-bold">Xóa</button>
                            <a href="${pageContext.request.contextPath}/admin/video" class="btn btn-secondary btn-sm px-3 fw-bold">Làm Mới</a>
                        </div>
                    </form>
                </div>
            </div>

            <div class="card shadow-sm border-0">
                <table class="table table-striped align-middle mb-0 text-center">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Tiêu Đề</th>
                            <th>Lượt Xem</th>
                            <th>Trạng Thái</th>
                            <th>Hành Động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="v" items="${videoList}">
                            <tr>
                                <td class="fw-bold">${v.id}</td>
                                <td class="text-start text-truncate" style="max-width: 250px;">${v.title}</td>
                                <td><span class="badge bg-danger">${v.views}</span></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${v.active}">
                                            <span class="badge bg-success">Active</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-warning">InActive</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/admin/video/edit/${v.id}" class="btn btn-info btn-sm text-white fw-bold px-2">Sửa</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

        </div>
    </div>
</div>

</body>
</html>