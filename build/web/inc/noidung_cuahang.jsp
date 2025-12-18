<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container my-5">
    <div class="row">
        <div class="col-lg-3 mb-4">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-primary text-white fw-bold">DANH MỤC</div>
                <div class="list-group list-group-flush">
                    <a href="${pageContext.request.contextPath}/cuahang" class="list-group-item list-group-item-action ${activeCid == null || activeCid == 0 ? 'active' : ''}">Tất cả sản phẩm</a>
                    <c:forEach var="c" items="${listCategory}">
                        <a href="${pageContext.request.contextPath}/cuahang?cid=${c.id}" class="list-group-item list-group-item-action ${activeCid == c.id ? 'active' : ''}">${c.name}</a>
                    </c:forEach>
                </div>
            </div>
        </div>

        <div class="col-lg-9">
            <h4 class="mb-4 fw-bold border-bottom pb-2">${title != null ? title : 'Sản Phẩm'}</h4>
            
            <div class="row g-4">
                <c:forEach var="p" items="${listProduct}">
                    <div class="col-md-4 col-sm-6">
                        <div class="card h-100 border-0 shadow-sm product-card">
                            <a href="${pageContext.request.contextPath}/chitietsanpham?id=${p.id}" class="overflow-hidden d-block rounded-top">
                                <img src="${pageContext.request.contextPath}/assets/images/${p.image}" class="card-img-top" style="height: 220px; object-fit: cover;" onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.png'">
                            </a>
                            
                            <c:if test="${p.promotionPrice > 0}">
                                <div class="position-absolute top-0 end-0 m-2 badge bg-danger rounded-pill">Sale</div>
                            </c:if>

                            <div class="card-body text-center">
                                <h6 class="card-title">
                                    <a href="${pageContext.request.contextPath}/chitietsanpham?id=${p.id}" class="text-decoration-none text-dark fw-bold hover-primary">${p.name}</a>
                                </h6>
                                <div class="mb-3">
                                    <c:choose>
                                        <c:when test="${p.promotionPrice > 0}">
                                            <span class="text-muted text-decoration-line-through small me-1"><fmt:formatNumber value="${p.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                                            <span class="text-danger fw-bold"><fmt:formatNumber value="${p.promotionPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-primary fw-bold"><fmt:formatNumber value="${p.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                
                                <div class="d-flex justify-content-center gap-2">
                                    <a href="${pageContext.request.contextPath}/giohang?action=add&id=${p.id}" class="btn btn-outline-primary btn-sm rounded-circle" title="Thêm vào giỏ" style="width: 35px; height: 35px; display: flex; align-items: center; justify-content: center;">
                                        <i class="fas fa-cart-plus"></i>
                                    </a>
                                    
                                    <a href="${pageContext.request.contextPath}/giohang?action=add&id=${p.id}&mode=buy_now" class="btn btn-primary btn-sm rounded-pill px-3 d-flex align-items-center">
                                        Mua ngay
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                
                <c:if test="${empty listProduct}">
                    <div class="col-12 text-center py-5">
                        <p class="text-muted">Không tìm thấy sản phẩm nào.</p>
                    </div>
                </c:if>
            </div>
            
            <c:if test="${totalPages > 1}">
                <nav aria-label="Page navigation" class="mt-5">
                    <ul class="pagination justify-content-center">
                        <c:forEach begin="1" end="${totalPages}" var="i">
                            <li class="page-item ${currentPage == i ? 'active' : ''}">
                                <a class="page-link" href="${pageContext.request.contextPath}/cuahang?page=${i}&cid=${currentCid}&keyword=${searchKeyword}">${i}</a>
                            </li>
                        </c:forEach>
                    </ul>
                </nav>
            </c:if>
        </div>
    </div>
</div>