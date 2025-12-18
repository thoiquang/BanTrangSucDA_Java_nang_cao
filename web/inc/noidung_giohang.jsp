<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container my-5">
    <h3 class="fw-bold mb-4">GIỎ HÀNG</h3>

    <c:if test="${empty sessionScope.cart}">
        <div class="alert alert-warning text-center">
            Giỏ hàng của bạn đang trống. 
            <a href="${pageContext.request.contextPath}/cuahang" class="fw-bold text-decoration-none">Mua sắm ngay</a>
        </div>
    </c:if>

    <c:if test="${not empty sessionScope.cart}">
        <div class="card shadow-sm">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead class="table-light">
                        <tr>
                            <th class="ps-4">Sản phẩm</th>
                            <th class="text-end">Đơn giá</th>
                            <th class="text-center">Số lượng</th>
                            <th class="text-end">Thành tiền</th>
                            <th class="text-center" style="width: 50px;"></th> </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${sessionScope.cart}">
                            <tr>
                                <td class="ps-4 align-middle">
                                    <img src="${pageContext.request.contextPath}/assets/images/${item.product.image}" width="50" class="rounded me-2" onerror="this.src='https://dummyimage.com/50x50/dee2e6/6c757d.jpg'">
                                    <a href="${pageContext.request.contextPath}/chitietsanpham?id=${item.product.id}" class="text-dark text-decoration-none fw-bold">
                                        ${item.product.name}
                                    </a>
                                </td>
                                <td class="text-end align-middle">
                                    <c:choose>
                                        <c:when test="${item.product.promotionPrice > 0}">
                                            <fmt:formatNumber value="${item.product.promotionPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                        </c:when>
                                        <c:otherwise>
                                            <fmt:formatNumber value="${item.product.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                
                                <td class="align-middle text-center">
                                    <div class="d-flex justify-content-center align-items-center">
                                        <a href="${pageContext.request.contextPath}/giohang?action=update&id=${item.product.id}&quantity=${item.quantity - 1}" 
                                           class="btn btn-outline-secondary btn-sm rounded-0 ${item.quantity <= 1 ? 'disabled' : ''}" 
                                           style="width: 30px; height: 31px; display: flex; align-items: center; justify-content: center;">-</a>
                                           
                                        <input type="text" value="${item.quantity}" class="form-control form-control-sm text-center border-secondary rounded-0 border-start-0 border-end-0 fw-bold bg-white" 
                                               style="width: 50px; height: 31px;" readonly>
                                               
                                        <a href="${pageContext.request.contextPath}/giohang?action=update&id=${item.product.id}&quantity=${item.quantity + 1}" 
                                           class="btn btn-outline-secondary btn-sm rounded-0" 
                                           style="width: 30px; height: 31px; display: flex; align-items: center; justify-content: center;">+</a>
                                    </div>
                                </td>

                                <td class="text-end align-middle fw-bold">
                                    <fmt:formatNumber value="${item.totalPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                </td>
                                <td class="text-center align-middle">
                                    <a href="${pageContext.request.contextPath}/giohang?action=delete&id=${item.product.id}" class="text-danger" title="Xóa sản phẩm" onclick="return confirm('Xóa sản phẩm này?')">
                                        <i class="fas fa-trash-alt"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            
            <div class="card-footer bg-white p-3">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <a href="${pageContext.request.contextPath}/cuahang" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-1"></i> Tiếp tục mua sắm
                        </a>
                    </div>
                    <div class="col-md-6 text-end">
                        <span class="me-3 fw-bold">Tổng tiền: <span class="text-danger fs-5"><fmt:formatNumber value="${totalMoney}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span></span>
                        <a href="${pageContext.request.contextPath}/thanhtoan" class="btn btn-primary">Thanh Toán</a>
                    </div>
                </div>
            </div>
        </div>
    </c:if>
</div>