<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<h4 class="fw-bold mb-4 text-uppercase border-start border-4 border-primary ps-3">Lịch sử đơn hàng</h4>

<div class="card border-0 shadow-sm">
    <div class="card-body p-0">
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="bg-light text-uppercase text-secondary small">
                    <tr>
                        <th scope="col" class="py-3 ps-4">Mã đơn</th>
                        <th scope="col" class="py-3">Ngày đặt</th>
                        <th scope="col" class="py-3 text-end">Tổng thanh toán</th>
                        <th scope="col" class="py-3 text-center">Trạng thái</th>
                        <th scope="col" class="py-3 text-center">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${listOrder}">
                        <tr>
                            <td class="ps-4 fw-bold">#${o.id}</td>
                            
                            <td>
                                <fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm"/>
                            </td>
                            
                            <td class="text-end fw-bold text-primary">
                                <fmt:formatNumber value="${o.totalMoney}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                
                                <c:if test="${o.discountMoney > 0}">
                                    <div style="font-size: 0.75rem; color: #198754; font-weight: normal; margin-top: 2px;">
                                        <i class="fas fa-tag"></i> Giảm: -<fmt:formatNumber value="${o.discountMoney}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                    </div>
                                </c:if>
                            </td>
                            
                            <td class="text-center">
                                <span class="badge rounded-pill ${o.status == 'Đã giao' ? 'bg-success' : (o.status == 'Đã hủy' ? 'bg-danger' : 'bg-warning text-dark')}">
                                    ${o.status}
                                </span>
                            </td>
                            
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/taikhoan?action=chitietdonhang&id=${o.id}" 
                                   class="btn btn-outline-primary btn-sm rounded-pill px-3">
                                    Xem chi tiết
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <c:if test="${empty listOrder}">
                        <tr>
                            <td colspan="5" class="text-center py-5 text-muted">
                                <i class="fas fa-box-open fa-3x mb-3 opacity-50"></i>
                                <p>Bạn chưa có đơn hàng nào.</p>
                                <a href="${pageContext.request.contextPath}/cuahang" class="btn btn-primary btn-sm">Mua sắm ngay</a>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>