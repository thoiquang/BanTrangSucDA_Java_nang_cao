<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container my-5">
    <h2 class="text-center mb-4 text-uppercase fw-bold">Thanh Toán Đơn Hàng</h2>
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card p-4 shadow-sm border-0">
                
                <div class="mb-4 pb-3 border-bottom">
                    <h5 class="fw-bold mb-3"><i class="fas fa-ticket-alt text-warning me-2"></i>Mã giảm giá / Voucher</h5>
                    
                    <form action="${pageContext.request.contextPath}/magiamgia" method="POST" class="d-flex gap-2">
                        <input type="hidden" name="action" value="apply">
                        <input type="text" name="code" class="form-control" placeholder="Nhập mã (VD: SALE10)" value="${sessionScope.appliedCoupon.code}">
                        <button class="btn btn-dark text-nowrap">Áp dụng</button>
                    </form>
                    
                    <c:if test="${not empty sessionScope.couponSuccess}">
                        <div class="alert alert-success mt-2 py-2 small d-flex justify-content-between align-items-center">
                            <span><i class="fas fa-check-circle"></i> ${sessionScope.couponSuccess}</span>
                            <a href="${pageContext.request.contextPath}/magiamgia?action=remove" class="text-danger fw-bold text-decoration-none">Hủy</a>
                        </div>
                    </c:if>
                    <c:if test="${not empty sessionScope.couponError}">
                        <div class="alert alert-danger mt-2 py-2 small">
                            <i class="fas fa-times-circle"></i> ${sessionScope.couponError}
                        </div>
                    </c:if>
                </div>

                <form action="${pageContext.request.contextPath}/thanhtoan" method="POST">
                    
                    <h5 class="fw-bold mb-3 border-bottom pb-2">1. Thông tin giao hàng</h5>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Họ tên người nhận</label>
                        <input type="text" class="form-control" name="fullname" value="${sessionScope.user.fullName}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Số điện thoại</label>
                        <input type="text" class="form-control" name="phone" value="${sessionScope.user.phone}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Địa chỉ nhận hàng</label>
                        <textarea class="form-control" name="address" rows="2" required>${sessionScope.user.address}</textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Ghi chú đơn hàng</label>
                        <textarea class="form-control" name="note" rows="2"></textarea>
                    </div>

                    <h5 class="fw-bold mb-3 mt-4 border-bottom pb-2">2. Phương thức thanh toán</h5>
                    <div class="my-3">
                        <div class="form-check p-3 border rounded mb-2 bg-white d-flex align-items-center">
                            <input id="cod" name="paymentMethod" type="radio" class="form-check-input me-3" value="COD" checked required>
                            <label class="form-check-label fw-bold w-100 cursor-pointer" for="cod">
                                <i class="fas fa-money-bill-wave text-success me-2"></i>Thanh toán khi nhận hàng (COD)
                            </label>
                        </div>
                        
                        <div class="form-check p-3 border rounded bg-white">
                            <div class="d-flex align-items-center">
                                <input id="wallet" name="paymentMethod" type="radio" class="form-check-input me-3" value="WALLET"
                                    ${sessionScope.user.balance < finalTotal ? 'disabled' : ''}>
                                <label class="form-check-label w-100 cursor-pointer" for="wallet">
                                    <div><i class="fas fa-wallet text-primary me-2"></i><span class="fw-bold">Thanh toán bằng Ví</span></div>
                                </label>
                            </div>
                            <div class="ps-4 ms-2 mt-2 border-top pt-2 small text-muted">
                                Số dư ví: <span class="text-primary fw-bold"><fmt:formatNumber value="${sessionScope.user.balance}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                                <c:if test="${sessionScope.user.balance < finalTotal}">
                                    <div class="text-danger mt-1">
                                        <i class="fas fa-exclamation-circle"></i> Không đủ số dư (Cần <fmt:formatNumber value="${finalTotal}" type="currency" currencyCode="VND" maxFractionDigits="0"/>). 
                                        <a href="${pageContext.request.contextPath}/taikhoan?action=naptien" target="_blank" class="fw-bold text-danger">Nạp ngay</a>
                                    </div>
                                </c:if>
                            </div>
                        </div>
                    </div>
                    
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger"><i class="fas fa-exclamation-triangle me-2"></i>${error}</div>
                    </c:if>

                    <div class="bg-light p-3 rounded mt-4 mb-3">
                        <div class="d-flex justify-content-between mb-2">
                            <span>Tạm tính:</span>
                            <span class="fw-bold"><fmt:formatNumber value="${originalTotal}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                        </div>
                        
                        <c:if test="${discountAmount > 0}">
                            <div class="d-flex justify-content-between mb-2 text-success">
                                <span><i class="fas fa-tag"></i> Mã giảm giá (${sessionScope.appliedCoupon.code}):</span>
                                <span class="fw-bold">-<fmt:formatNumber value="${discountAmount}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                            </div>
                        </c:if>

                        <div class="d-flex justify-content-between align-items-center border-top pt-2">
                            <span class="h5 mb-0 text-muted">Tổng thanh toán:</span> 
                            <span class="h4 text-danger fw-bold mb-0"><fmt:formatNumber value="${finalTotal}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                        </div>
                    </div>
                    
                    <button class="btn btn-primary w-100 btn-lg fw-bold text-uppercase py-3 shadow-sm" type="submit">
                        <i class="fas fa-check-circle me-2"></i>XÁC NHẬN ĐẶT HÀNG
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>