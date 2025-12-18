<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div id="layoutSidenav_nav">
    <nav class="sb-sidenav accordion sb-sidenav-dark" id="sidenavAccordion">
        
        <a class="sidebar-brand" href="${pageContext.request.contextPath}/admin/dashboard">
            ADMIN HQ
        </a>

        <div class="sb-sidenav-menu">
            <div class="nav">
                <a class="nav-link ${pageContext.request.servletPath.contains('dashboard') ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/dashboard">
                    <div class="sb-nav-link-icon me-2"><i class="fas fa-tachometer-alt"></i></div> Bảng Điều Khiển
                </a>
                
                <div class="sb-sidenav-menu-heading">Quản lý cửa hàng</div>

                <a class="nav-link ${pageContext.request.servletPath.contains('sanpham') ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/sanpham">
                    <div class="sb-nav-link-icon me-2"><i class="fas fa-box"></i></div> Sản phẩm
                </a>
                <a class="nav-link ${pageContext.request.servletPath.contains('donhang') ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/donhang">
                    <div class="sb-nav-link-icon me-2"><i class="fas fa-shopping-cart"></i></div> Đơn hàng
                </a>
                <a class="nav-link ${pageContext.request.servletPath.contains('khachhang') ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/khachhang">
                    <div class="sb-nav-link-icon me-2"><i class="fas fa-users"></i></div> Khách hàng
                </a>
                <a class="nav-link ${pageContext.request.servletPath.contains('tintuc') ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/tintuc">
                    <div class="sb-nav-link-icon me-2"><i class="fas fa-newspaper"></i></div> Tin tức
                </a>
                <a class="nav-link ${pageContext.request.servletPath.contains('khuyenmai') ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/khuyenmai">
                    <div class="sb-nav-link-icon me-2"><i class="fas fa-tags"></i></div> Khuyến mãi
                </a>
                <a class="nav-link ${pageContext.request.servletPath.contains('tinnhan') ? 'active' : ''}" href="${pageContext.request.contextPath}/admin/tinnhan">
                    <div class="sb-nav-link-icon me-2"><i class="fas fa-comment-dots"></i></div> Tin nhắn
                </a>
                <a class="nav-link text-danger fw-bold" href="${pageContext.request.contextPath}/dangxuat">
                    <div class="sb-nav-link-icon me-2"><i class="fas fa-sign-out-alt"></i></div> Đăng xuất
                </a>
                    
                <a class="nav-link" href="${pageContext.request.contextPath}/home" target="_blank">
                    <div class="sb-nav-link-icon me-2"><i class="fas fa-globe"></i></div> Xem Trang Web
                </a>
            </div>
        </div>
        <div class="sb-sidenav-footer bg-secondary text-white p-3 small">
            <div class="small">Đang đăng nhập:</div> ${sessionScope.user.fullName}
        </div>
    </nav>
</div>