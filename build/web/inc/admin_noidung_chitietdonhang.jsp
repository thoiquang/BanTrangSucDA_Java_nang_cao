<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container-fluid px-4">
    <div class="d-flex justify-content-between align-items-center mt-4 mb-4">
        <h1 class="h3">Đơn Hàng #${order.id}</h1>
        <a href="donhang" class="btn btn-secondary">Quay lại</a>
    </div>

    <div class="row">
        <div class="col-lg-4">
            <div class="card mb-4">
                <div class="card-header fw-bold">Thông tin</div>
                <div class="card-body">
                    <p><strong>Người nhận:</strong> ${order.fullName}</p>
                    <p><strong>SĐT:</strong> ${order.phone}</p>
                    <p><strong>Địa chỉ:</strong> ${order.address}</p>
                    <p class="text-muted">Ghi chú: ${order.note}</p>
                </div>
            </div>
            
            <div class="card mb-4">
                <div class="card-header fw-bold">Xử lý</div>
                <div class="card-body">
                    <form action="donhang" method="GET">
                        <input type="hidden" name="action" value="update_status">
                        <input type="hidden" name="id" value="${order.id}">
                        <select name="status" class="form-select mb-3">
                            <option value="Đang xử lý" ${order.status == 'Đang xử lý' ? 'selected' : ''}>Đang xử lý</option>
                            <option value="Đang giao hàng" ${order.status == 'Đang giao hàng' ? 'selected' : ''}>Đang giao hàng</option>
                            <option value="Đã giao" ${order.status == 'Đã giao' ? 'selected' : ''}>Đã giao</option>
                            <option value="Đã hủy" ${order.status == 'Đã hủy' ? 'selected' : ''}>Đã hủy</option>
                        </select>
                        <button class="btn btn-success w-100">Cập nhật</button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-lg-8">
            <div class="card mb-4">
                <div class="card-header fw-bold">Sản phẩm</div>
                <div class="card-body p-0">
                    <table class="table mb-0">
                        <thead class="table-light"><tr><th>SP</th><th>Giá</th><th>SL</th><th>Thành tiền</th></tr></thead>
                        <tbody>
                            <c:forEach var="d" items="${details}">
                                <tr>
                                    <td>${d.product.name}</td>
                                    <td><fmt:formatNumber value="${d.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                                    <td>${d.quantity}</td>
                                    <td class="fw-bold"><fmt:formatNumber value="${d.totalPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                        <tfoot>
                            <tr class="table-secondary">
                                <td colspan="3" class="text-end fw-bold">TỔNG CỘNG:</td>
                                <td class="text-danger fw-bold"><fmt:formatNumber value="${order.totalMoney}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>