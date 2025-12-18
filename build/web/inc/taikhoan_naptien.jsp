<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<h4 class="fw-bold mb-4 text-uppercase border-start border-4 border-primary ps-3">Nạp tiền vào ví</h4>

<div class="alert alert-primary d-flex align-items-center mb-4">
    <i class="fas fa-wallet fa-2x me-3"></i>
    <div>
        <span class="d-block small">Số dư hiện tại:</span>
        <span class="fs-4 fw-bold">
            <fmt:formatNumber value="${sessionScope.user.balance}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
        </span>
    </div>
</div>

<c:if test="${not empty success}">
    <div class="alert alert-success alert-dismissible fade show">
        <i class="fas fa-check-circle me-2"></i>${success}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-danger alert-dismissible fade show">
        <i class="fas fa-times-circle me-2"></i>${error}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>

<div class="card shadow-sm border-0">
    <div class="card-body p-4">
        <form action="${pageContext.request.contextPath}/views/cong_thanh_toan.jsp" method="get">
            
            <div class="mb-4">
                <label class="form-label fw-bold">1. Chọn phương thức thanh toán:</label>
                <div class="row g-3">
                    <div class="col-md-4 col-6">
                        <label class="card h-100 border p-3 text-center cursor-pointer bg-light">
                            <input type="radio" name="nganhang" value="VNPAY" class="form-check-input mb-2" checked>
                            <div class="fw-bold text-primary">VNPAY QR</div>
                            <small class="text-muted">Quét mã nhanh</small>
                        </label>
                    </div>
                    <div class="col-md-4 col-6">
                        <label class="card h-100 border p-3 text-center cursor-pointer bg-light">
                            <input type="radio" name="nganhang" value="VIETINBANK" class="form-check-input mb-2">
                            <div class="fw-bold text-primary">VietinBank</div>
                            <small class="text-muted">Chuyển khoản</small>
                        </label>
                    </div>
                     <div class="col-md-4 col-12">
                        <label class="card h-100 border p-3 text-center cursor-pointer bg-light">
                            <input type="radio" name="nganhang" value="MOMO" class="form-check-input mb-2">
                            <div class="fw-bold text-primary">Ví Momo</div>
                            <small class="text-muted">Siêu ứng dụng</small>
                        </label>
                    </div>
                </div>
            </div>

            <div class="mb-4">
                <label class="form-label fw-bold">2. Nhập số tiền muốn nạp (VNĐ):</label>
                <div class="input-group input-group-lg">
                    <input type="number" name="amount" class="form-control fw-bold text-primary" placeholder="Ví dụ: 50000" min="10000" step="1000" required>
                    <span class="input-group-text fw-bold">₫</span>
                </div>
                <div class="form-text mt-2"><i class="fas fa-info-circle"></i> Số tiền tối thiểu là 10.000đ.</div>
            </div>

            <button type="submit" class="btn btn-primary w-100 py-3 fw-bold text-uppercase rounded-pill shadow-sm">
                <i class="fas fa-arrow-right me-2"></i> Tiếp tục thanh toán
            </button>
        </form>
    </div>
</div>