<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="col-md-3 col-lg-2 d-md-block admin-sidebar collapse px-0">
    <div class="py-3 text-center border-bottom border-secondary">
        <h5 class="fw-bold text-warning"><i class="fas fa-user-shield"></i> Admin Panel</h5>
        <small>Xin chào, ${sessionScope.user.fullName}</small>
    </div>
    
    <div class="mt-3">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="${pageContext.request.servletPath.contains('dashboard') ? 'active' : ''}">
            <i class="fas fa-tachometer-alt me-2"></i> Bảng điều khiển
        </a>
        <a href="${pageContext.request.contextPath}/admin/sanpham" class="${pageContext.request.servletPath.contains('sanpham') ? 'active' : ''}">
            <i class="fas fa-box me-2"></i> Quản lý Sản phẩm
        </a>
        <a href="${pageContext.request.contextPath}/admin/donhang" class="${pageContext.request.servletPath.contains('donhang') ? 'active' : ''}">
            <i class="fas fa-shopping-cart me-2"></i> Quản lý Đơn hàng
        </a>
        <a href="${pageContext.request.contextPath}/admin/khachhang" class="${pageContext.request.servletPath.contains('khachhang') ? 'active' : ''}">
            <i class="fas fa-users me-2"></i> Quản lý Khách hàng
        </a>
        
        <hr class="border-secondary mx-3">
        
        <a href="${pageContext.request.contextPath}/home" target="_blank">
            <i class="fas fa-globe me-2"></i> Xem Trang Web
        </a>
        <a href="${pageContext.request.contextPath}/dangxuat" class="text-danger">
            <i class="fas fa-sign-out-alt me-2"></i> Đăng xuất
        </a>
    </div>
</div>