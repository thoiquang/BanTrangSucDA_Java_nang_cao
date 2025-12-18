<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container-fluid px-4">
    <div class="d-flex justify-content-between align-items-center mt-4 mb-4">
        <h1 class="h3">${coupon != null ? 'Cập Nhật Mã' : 'Thêm Mã Mới'}</h1>
        <a href="${pageContext.request.contextPath}/admin/khuyenmai" class="btn btn-secondary">Quay lại</a>
    </div>

    <div class="card mb-4">
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/khuyenmai" method="POST">
                <input type="hidden" name="action" value="${coupon != null ? 'update' : 'insert'}">
                <c:if test="${coupon != null}"><input type="hidden" name="id" value="${coupon.id}"></c:if>

                <div class="mb-3">
                    <label class="form-label fw-bold">Mã Code (Ví dụ: SALE10)</label>
                    <input type="text" class="form-control" name="code" value="${coupon.code}" required style="text-transform: uppercase;">
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Giảm theo %</label>
                        <input type="number" class="form-control" name="discount_percent" value="${coupon != null ? coupon.discountPercent : 0}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Hoặc Giảm tiền mặt (VNĐ)</label>
                        <input type="number" class="form-control" name="discount_amount" value="${coupon != null ? coupon.discountAmount : 0}">
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Đơn hàng tối thiểu</label>
                        <input type="number" class="form-control" name="min_order_value" value="${coupon != null ? coupon.minOrderValue : 0}">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Ngày hết hạn</label>
                        <input type="date" class="form-control" name="expiration_date" value="${coupon.expirationDate}">
                    </div>
                </div>
                
                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Giới hạn số lần dùng</label>
                        <input type="number" class="form-control" name="usage_limit" value="${coupon != null ? coupon.usageLimit : 100}">
                    </div>
                    <div class="col-md-6 d-flex align-items-end">
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="status" value="true" ${coupon == null || coupon.status ? 'checked' : ''}>
                            <label class="form-check-label fw-bold">Kích hoạt mã này</label>
                        </div>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary px-4">Lưu Dữ Liệu</button>
            </form>
        </div>
    </div>
</div>