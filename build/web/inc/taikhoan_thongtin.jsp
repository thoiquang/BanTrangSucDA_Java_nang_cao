<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="card shadow-sm border-0">
    <div class="card-header bg-white py-3">
        <h5 class="mb-0 fw-bold"><i class="fas fa-user-edit me-2"></i> Thông Tin Cá Nhân</h5>
    </div>
    <div class="card-body">
        <c:if test="${not empty message}">
            <div class="alert alert-success">${message}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/taikhoan" method="POST">
            <input type="hidden" name="action" value="update_profile">
            
            <div class="mb-3">
                <label class="form-label fw-bold">Email (Tên đăng nhập)</label>
                <input type="text" class="form-control" value="${sessionScope.user.email}" disabled readonly>
                <small class="text-muted">Email không thể thay đổi.</small>
            </div>
            
            <div class="mb-3">
                <label class="form-label fw-bold">Họ và tên</label>
                <input type="text" class="form-control" name="fullname" value="${sessionScope.user.fullName}" required>
            </div>
            
            <div class="mb-3">
                <label class="form-label fw-bold">Số điện thoại</label>
                <input type="text" class="form-control" name="phone" value="${sessionScope.user.phone}">
            </div>
            
            <div class="mb-3">
                <label class="form-label fw-bold">Địa chỉ giao hàng mặc định</label>
                <textarea class="form-control" name="address" rows="3">${sessionScope.user.address}</textarea>
            </div>
            
            <button type="submit" class="btn btn-primary">
                <i class="fas fa-save me-2"></i> Cập Nhật Thông Tin
            </button>
        </form>
    </div>
</div>