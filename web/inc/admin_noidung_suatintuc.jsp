<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container-fluid px-4">
    <div class="d-flex justify-content-between align-items-center mt-4 mb-4">
        <h1 class="h3">${action} Tin Tức</h1>
        <a href="${pageContext.request.contextPath}/admin/tintuc" class="btn btn-secondary">Quay lại</a>
    </div>
    <div class="card mb-4">
        <div class="card-body">
            <form method="post" action="${pageContext.request.contextPath}/admin/tintuc/sua" enctype="multipart/form-data">
                <c:if test="${news != null}">
                    <input type="hidden" name="id" value="${news.id}">
                    <input type="hidden" name="oldImage" value="${news.image}">
                </c:if>
                <div class="mb-3"><label class="fw-bold">Tiêu đề</label><input type="text" class="form-control" name="title" value="${news.title}" required></div>
                <div class="mb-3"><label class="fw-bold">Ảnh đại diện</label><input type="file" class="form-control" name="imageFile"></div>
                <div class="mb-3"><label class="fw-bold">Mô tả ngắn</label><textarea class="form-control" name="shortDescription" rows="2">${news.shortDescription}</textarea></div>
                <div class="mb-3"><label class="fw-bold">Nội dung chi tiết</label><textarea class="form-control" name="content" rows="6">${news.content}</textarea></div>
                <button type="submit" class="btn btn-primary">Lưu Bài Viết</button>
            </form>
        </div>
    </div>
</div>