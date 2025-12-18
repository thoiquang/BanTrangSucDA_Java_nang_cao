<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container-fluid px-4">
    <div class="d-flex justify-content-between align-items-center mt-4 mb-4">
        <h1 class="h3">Quản Lý Sản Phẩm</h1>
        <a href="${pageContext.request.contextPath}/admin/sanpham?action=create" class="btn btn-primary"><i class="fas fa-plus me-2"></i> Thêm Mới</a>
    </div>
    
    <div class="card mb-4">
        <div class="card-header"><i class="fas fa-table me-1"></i> Danh Sách Sản Phẩm</div>
        <div class="card-body">
            <table class="table table-bordered table-hover">
                <thead class="table-light text-center">
                    <tr><th>ID</th><th>Ảnh</th><th>Tên sản phẩm</th><th>Giá gốc</th><th>Kho</th><th>Hành động</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${requestScope.listProduct}">
                        <tr>
                            <td class="text-center">#${p.id}</td>
                            <td class="text-center"><img src="${pageContext.request.contextPath}/assets/images/${p.image}" style="width:50px; height:50px; object-fit:cover" onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'"></td>
                            <td>${p.name}</td>
                            <td class="text-end"><fmt:formatNumber value="${p.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                            <td class="text-center">${p.quantity}</td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/admin/sanpham?action=edit&id=${p.id}" class="btn btn-sm btn-info text-white"><i class="fas fa-edit"></i></a>
                                <a href="${pageContext.request.contextPath}/admin/sanpham?action=delete&id=${p.id}" class="btn btn-sm btn-danger" onclick="return confirm('Xóa sản phẩm này?')"><i class="fas fa-trash"></i></a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>