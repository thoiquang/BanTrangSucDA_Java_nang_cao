<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<header class="main-header sticky-top">
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm py-3">
        <div class="container">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
                <img src="${pageContext.request.contextPath}/assets/images/logo.png" alt="Trang Sức HQ" height="50" style="object-fit: contain;" onerror="this.src='https://dummyimage.com/150x50/dee2e6/6c757d.jpg&text=HQ+JEWELRY'">
            </a>
            
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            
            <div class="collapse navbar-collapse justify-content-center" id="navbarNav">
                <ul class="navbar-nav mx-auto fw-bold">
                    <li class="nav-item px-2"><a class="nav-link ${pageContext.request.servletPath.contains('trangchu') ? 'active' : ''}" href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
                    <li class="nav-item px-2"><a class="nav-link ${pageContext.request.servletPath.contains('cuahang') ? 'active' : ''}" href="${pageContext.request.contextPath}/cuahang">Cửa hàng</a></li>
                    <li class="nav-item px-2"><a class="nav-link ${pageContext.request.servletPath.contains('tintuc') ? 'active' : ''}" href="${pageContext.request.contextPath}/tintuc">Tin tức</a></li>
                    <li class="nav-item px-2"><a class="nav-link ${pageContext.request.servletPath.contains('gioithieu') ? 'active' : ''}" href="${pageContext.request.contextPath}/gioithieu">Giới thiệu</a></li>
                </ul>
            </div>
            
            <div class="d-flex align-items-center">
                
                <form class="d-none d-lg-flex me-3" action="${pageContext.request.contextPath}/cuahang" method="GET">
                    <div class="input-group">
                        <input class="form-control border-end-0 rounded-pill rounded-end" type="search" name="keyword" placeholder="Tìm kiếm...">
                        <span class="input-group-text bg-white border-start-0 rounded-pill rounded-start">
                            <button class="btn btn-sm p-0" type="submit"><i class="fas fa-search text-muted"></i></button>
                        </span>
                    </div>
                </form>
                
                <c:if test="${not empty sessionScope.user}">
                    <div class="d-none d-lg-flex align-items-center me-3 text-success fw-bold border rounded-pill px-3 py-1 bg-light">
                        <i class="fas fa-wallet me-2"></i>
                        <span>
                            <fmt:formatNumber value="${sessionScope.user.balance}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                        </span>
                    </div>
                </c:if>
                
                <a href="${pageContext.request.contextPath}/giohang" class="btn btn-outline-dark position-relative me-3 border-0">
                    <i class="fas fa-shopping-cart fa-lg"></i>
                    <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" style="font-size: 0.6rem;">
                        ${sessionScope.cart != null ? sessionScope.cart.size() : 0}
                    </span>
                </a>

                <c:if test="${not empty sessionScope.user}">
                    <div class="dropdown me-3">
                        <a href="#" class="position-relative text-dark" id="notifDropdown" data-bs-toggle="dropdown" onclick="loadFullNotif()">
                            <i class="fas fa-bell fa-lg"></i>
                            <span id="notif-badge" class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" 
                                  style="font-size: 0.6rem; display:none;">0</span>
                        </a>
                        <ul class="dropdown-menu dropdown-menu-end shadow border-0" id="notif-items" style="width: 300px; max-height: 400px; overflow-y: auto; border-radius: 10px;">
                            <li><h6 class="dropdown-header fw-bold border-bottom pb-2">Thông báo mới nhất</h6></li>
                            <div id="notif-content-ajax">
                                <li class="text-center py-3 text-muted small">Đang tải...</li>
                            </div>
                        </ul>
                    </div>
                </c:if>
                <div class="dropdown">
                    <button class="btn btn-outline-dark dropdown-toggle border-0" type="button" id="userMenu" data-bs-toggle="dropdown">
                        <i class="fas fa-user-circle fa-lg me-1"></i>
                        <span class="d-none d-md-inline small">${sessionScope.user != null ? sessionScope.user.fullName : 'Tài khoản'}</span>
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end shadow">
                        <c:choose>
                            <c:when test="${not empty sessionScope.user}">
                                <li><h6 class="dropdown-header">Xin chào, ${sessionScope.user.fullName}</h6></li>
                                
                                <li class="d-lg-none"><a class="dropdown-item fw-bold text-success" href="#"><i class="fas fa-wallet me-2"></i>Ví: <fmt:formatNumber value="${sessionScope.user.balance}" type="currency" currencyCode="VND" maxFractionDigits="0"/></a></li>
                                <li><hr class="dropdown-divider d-lg-none"></li>
                                
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/taikhoan"><i class="fas fa-id-card me-2"></i> Hồ sơ của tôi</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/taikhoan?action=naptien"><i class="fas fa-coins me-2"></i> Nạp tiền vào ví</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/taikhoan?action=donhang"><i class="fas fa-box-open me-2"></i> Đơn mua</a></li>
                                
                                <c:if test="${sessionScope.user.role == 'admin'}">
                                    <li><hr class="dropdown-divider"></li>
                                    <li><a class="dropdown-item text-primary fw-bold" href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-user-shield me-2"></i> Trang Admin</a></li>
                                </c:if>
                                
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/dangxuat"><i class="fas fa-sign-out-alt me-2"></i> Đăng xuất</a></li>
                            </c:when>
                            <c:otherwise>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/dangnhap"><i class="fas fa-sign-in-alt me-2"></i> Đăng nhập</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/dangky"><i class="fas fa-user-plus me-2"></i> Đăng ký</a></li>
                            </c:otherwise>
                        </c:choose>
                    </ul>
                </div>
            </div>
        </div>
    </nav>
</header>

<c:if test="${not empty sessionScope.user}">
<script>
    // 1. Hàm kiểm tra số lượng thông báo chưa đọc (Chạy ngầm mỗi 5 giây)
    function checkNotifCount() {
        fetch('${pageContext.request.contextPath}/thongbao?action=count')
            .then(res => res.text())
            .then(count => {
                let badge = document.getElementById('notif-badge');
                let c = parseInt(count);
                if(c > 0) {
                    badge.innerText = c > 9 ? '9+' : c;
                    badge.style.display = 'block';
                } else {
                    badge.style.display = 'none';
                }
            })
            .catch(err => console.log("Lỗi check notif"));
    }
    function loadFullNotif() {
        fetch('${pageContext.request.contextPath}/thongbao?action=list')
            .then(res => res.text())
            .then(html => {
                document.getElementById('notif-content-ajax').innerHTML = html;
                document.getElementById('notif-badge').style.display = 'none';
            });
    }
    setInterval(checkNotifCount, 5000); 
    checkNotifCount();
</script>
</c:if>