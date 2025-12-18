<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container-fluid px-4">
    <div class="d-flex justify-content-between align-items-center mt-4 mb-4">
        <h1 class="h3">Quản Lý Tin Tức</h1>
        <a href="${pageContext.request.contextPath}/admin/tintuc/sua" class="btn btn-success"><i class="fas fa-plus me-2"></i> Thêm mới</a>
    </div>
    <div class="card mb-4">
        <div class="card-body">
            <table class="table table-striped">
                <thead><tr><th>ID</th><th>Ảnh</th><th>Tiêu đề</th><th>Ngày tạo</th><th>Thao tác</th></tr></thead>
                <tbody>
                    <c:forEach var="n" items="${listNews}">
                        <tr>
                            <td>${n.id}</td>
                            <td><img src="${pageContext.request.contextPath}/assets/images/${n.image}" width="60" onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'"></td>
                            <td>${n.title}</td>
                            <td><fmt:formatDate value="${n.createdDate}" pattern="dd/MM/yyyy"/></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/admin/tintuc/sua?id=${n.id}" class="btn btn-sm btn-info text-white">Sửa</a>
                                <a href="${pageContext.request.contextPath}/admin/tintuc?action=delete&id=${n.id}" class="btn btn-sm btn-danger" onclick="return confirm('Xóa tin tức này?')">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>