<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container-fluid px-4">
    <div class="d-flex justify-content-between align-items-center mt-4 mb-4">
        <h1 class="h3">Quản Lý Mã Giảm Giá</h1>
        <a href="${pageContext.request.contextPath}/admin/khuyenmai?action=create" class="btn btn-primary"><i class="fas fa-plus me-2"></i> Tạo Mã Mới</a>
    </div>
    
    <div class="card mb-4">
        <div class="card-body">
            <table class="table table-bordered table-hover align-middle">
                <thead class="table-light text-center">
                    <tr>
                        <th>ID</th>
                        <th>Mã Code</th>
                        <th>Giảm giá</th>
                        <th>Đơn tối thiểu</th>
                        <th>Hạn dùng</th>
                        <th>Lượt dùng</th>
                        <th>Trạng thái</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="c" items="${listCoupon}">
                        <tr>
                            <td class="text-center">#${c.id}</td>
                            <td class="fw-bold text-primary">${c.code}</td>
                            <td>
                                <c:if test="${c.discountPercent > 0}">${c.discountPercent}%</c:if>
                                <c:if test="${c.discountAmount > 0}"><fmt:formatNumber value="${c.discountAmount}" type="currency" currencyCode="VND"/></c:if>
                            </td>
                            <td><fmt:formatNumber value="${c.minOrderValue}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                            <td><fmt:formatDate value="${c.expirationDate}" pattern="dd/MM/yyyy"/></td>
                            <td class="text-center">${c.usedCount} / ${c.usageLimit}</td>
                            <td class="text-center">
                                <span class="badge ${c.status ? 'bg-success' : 'bg-secondary'}">${c.status ? 'Kích hoạt' : 'Ẩn'}</span>
                            </td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/admin/khuyenmai?action=edit&id=${c.id}" class="btn btn-sm btn-info text-white"><i class="fas fa-edit"></i></a>
                                <a href="${pageContext.request.contextPath}/admin/khuyenmai?action=delete&id=${c.id}" class="btn btn-sm btn-danger" onclick="return confirm('Xóa mã này?')"><i class="fas fa-trash"></i></a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>