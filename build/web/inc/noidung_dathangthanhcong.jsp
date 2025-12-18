<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="container my-5 text-center py-5">
    <div class="mb-3"><i class="fas fa-check-circle text-success fa-5x"></i></div>
    <h2 class="fw-bold text-success">Đặt Hàng Thành Công!</h2>
    <p class="lead">Cảm ơn bạn đã mua sắm tại Trang Sức HQ.</p>
    <div class="mt-4">
        <a href="${pageContext.request.contextPath}/cuahang" class="btn btn-primary me-2">Tiếp tục mua sắm</a>
        <a href="${pageContext.request.contextPath}/taikhoan?action=donhang" class="btn btn-outline-secondary">Xem đơn hàng</a>
    </div>
</div>