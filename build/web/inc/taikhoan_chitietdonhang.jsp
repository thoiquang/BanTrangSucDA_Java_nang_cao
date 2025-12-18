<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="row">
    <div class="col-lg-12 mb-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4 class="fw-bold text-uppercase text-secondary border-start border-4 border-primary ps-3">
                Chi tiết đơn hàng #${order.id}
            </h4>
            
            <div>
                <c:if test="${order.status == 'Đang xử lý'}">
                    <a href="${pageContext.request.contextPath}/taikhoan?action=huy_donhang&id=${order.id}" 
                       class="btn btn-danger btn-sm me-2" 
                       onclick="return confirm('Bạn có chắc chắn muốn hủy đơn hàng này không?');">
                        <i class="fas fa-times-circle me-1"></i> Hủy đơn hàng
                    </a>
                </c:if>

                <a href="${pageContext.request.contextPath}/taikhoan?action=donhang" class="btn btn-outline-secondary btn-sm">
                    <i class="fas fa-arrow-left me-2"></i> Quay lại danh sách
                </a>
            </div>
        </div>
        
        <c:if test="${param.msg == 'success'}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle me-2"></i> Cảm ơn bạn đã đánh giá sản phẩm!
            </div>
        </c:if>
         <c:if test="${param.msg == 'error'}">
            <div class="alert alert-danger">
                <i class="fas fa-exclamation-triangle me-2"></i> Có lỗi xảy ra khi gửi đánh giá.
            </div>
        </c:if>
    </div>

    <div class="col-lg-12">
        <div class="card shadow-sm border-0 mb-4">
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6 border-end">
                        <h6 class="fw-bold text-primary"><i class="fas fa-map-marker-alt me-2"></i>Địa chỉ nhận hàng</h6>
                        <hr class="my-2">
                        <p class="mb-1"><strong>Người nhận:</strong> ${order.fullName}</p>
                        <p class="mb-1"><strong>SĐT:</strong> ${order.phone}</p>
                        <p class="mb-1"><strong>Địa chỉ:</strong> ${order.address}</p>
                        <p class="mb-0 text-muted small"><em>Ghi chú: ${empty order.note ? 'Không có' : order.note}</em></p>
                    </div>
                    <div class="col-md-6 ps-md-4 mt-3 mt-md-0">
                        <h6 class="fw-bold text-primary"><i class="fas fa-info-circle me-2"></i>Thông tin đơn hàng</h6>
                        <hr class="my-2">
                        <p class="mb-1"><strong>Ngày đặt:</strong> <fmt:formatDate value="${order.createdAt}" pattern="dd/MM/yyyy HH:mm:ss"/></p> 
                        <p class="mb-1"><strong>Trạng thái:</strong> 
                            <span class="badge ${order.status == 'Đã giao' ? 'bg-success' : (order.status == 'Đã hủy' ? 'bg-danger' : 'bg-warning text-dark')} fs-6">
                                ${order.status}
                            </span>
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-lg-12">
        <div class="card shadow-sm border-0">
            <div class="card-header bg-white py-3">
                <h6 class="mb-0 fw-bold"><i class="fas fa-box-open me-2"></i>Sản phẩm đã mua</h6>
            </div>
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="bg-light">
                        <tr>
                            <th style="width: 40%">Sản phẩm</th>
                            <th class="text-end">Đơn giá</th>
                            <th class="text-center">Số lượng</th>
                            <th class="text-end">Thành tiền</th>
                            <th class="text-center">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="d" items="${details}">
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center">
                                        <img src="${pageContext.request.contextPath}/assets/images/${d.product.image != null ? d.product.image : 'no-image.png'}" 
                                             class="rounded border me-3" 
                                             style="width: 60px; height: 60px; object-fit: cover;"
                                             onerror="this.src='https://dummyimage.com/60x60/dee2e6/6c757d.jpg'">
                                        <p class="mb-0 fw-bold text-dark">${d.product.name}</p>
                                    </div>
                                </td>
                                <td class="text-end">
                                    <fmt:formatNumber value="${d.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                </td>
                                <td class="text-center">${d.quantity}</td>
                                <td class="text-end fw-bold">
                                    <fmt:formatNumber value="${d.totalPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                </td>
                                
                                <td class="text-center">
                                    <c:if test="${order.status == 'Đã giao'}">
                                        <button type="button" class="btn btn-warning btn-sm text-white" 
                                                data-bs-toggle="modal" data-bs-target="#modalDanhGia"
                                                onclick="ganDuLieuDanhGia('${d.productId}', '${d.product.name}')">
                                            <i class="fas fa-star me-1"></i> Đánh giá
                                        </button>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                    <tfoot class="bg-light">
                        <c:if test="${order.discountMoney > 0}">
                            <tr>
                                <td colspan="3" class="text-end pt-3">Đã giảm giá:</td>
                                <td class="text-end text-success fs-5 pt-3">
                                    -<fmt:formatNumber value="${order.discountMoney}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                </td>
                                <td></td>
                            </tr>
                        </c:if>
                        
                        <tr>
                            <td colspan="3" class="text-end fw-bold pt-3">Tổng tiền thanh toán:</td>
                            <td class="text-end fw-bold text-danger fs-4 pt-3">
                                <fmt:formatNumber value="${order.totalMoney}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                            </td>
                            <td></td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="modalDanhGia" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/danhgia" method="POST">
                <div class="modal-header bg-warning text-white">
                    <h5 class="modal-title fw-bold">Đánh Giá Sản Phẩm</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <input type="hidden" name="product_id" id="reviewProductId">
                    <input type="hidden" name="order_id" value="${order.id}">
                    <p class="fw-bold text-center fs-5 text-primary mb-3" id="reviewProductName"></p>
                    <div class="mb-3 text-center">
                        <label class="form-label d-block fw-bold">Bạn cảm thấy thế nào?</label>
                        <select name="rating" class="form-select text-center text-warning fw-bold fs-5">
                            <option value="5" selected>⭐⭐⭐⭐⭐ (Tuyệt vời)</option>
                            <option value="4">⭐⭐⭐⭐ (Hài lòng)</option>
                            <option value="3">⭐⭐⭐ (Bình thường)</option>
                            <option value="2">⭐⭐ (Tệ)</option>
                            <option value="1">⭐ (Rất tệ)</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold">Nhận xét chi tiết:</label>
                        <textarea name="comment" class="form-control" rows="3" placeholder="Chia sẻ cảm nhận của bạn về sản phẩm..." required></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <button type="submit" class="btn btn-warning text-white fw-bold">
                        <i class="fas fa-paper-plane me-2"></i> Gửi Đánh Giá
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    function ganDuLieuDanhGia(id, name) {
        document.getElementById('reviewProductId').value = id;
        document.getElementById('reviewProductName').innerText = name;
    }
</script>