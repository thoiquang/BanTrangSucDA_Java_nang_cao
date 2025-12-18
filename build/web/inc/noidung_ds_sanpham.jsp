<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container my-5">
    <div class="row">
        <div class="col-lg-3 mb-4">
            <div class="card shadow-sm border-0">
                <div class="card-header bg-white border-0 fw-bold text-uppercase py-3">Danh Mục</div>
                <ul class="list-group list-group-flush">
                    <li class="list-group-item border-0"><a href="${pageContext.request.contextPath}/cuahang" class="text-decoration-none text-dark">Tất cả sản phẩm</a></li>
                    </ul>
            </div>
        </div>

        <div class="col-lg-9">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4 class="fw-bold mb-0">Sản Phẩm Của Chúng Tôi</h4>
                <select class="form-select w-auto border-0 shadow-sm bg-light">
                    <option selected>Mới nhất</option>
                    <option value="1">Giá tăng dần</option>
                    <option value="2">Giá giảm dần</option>
                </select>
            </div>

            <div class="row g-4">
                <c:forEach var="p" items="${listProduct}">
                    <div class="col-md-4 col-sm-6">
                        <div class="card h-100 border-0 shadow-sm product-card">
                            <a href="${pageContext.request.contextPath}/chitietsanpham?id=${p.id}" class="overflow-hidden d-block rounded-top">
                                <img src="${pageContext.request.contextPath}/assets/images/${p.image}" 
                                     class="card-img-top" 
                                     alt="${p.name}"
                                     style="height: 250px; object-fit: cover; transition: transform 0.3s ease;"
                                     onmouseover="this.style.transform='scale(1.05)'" 
                                     onmouseout="this.style.transform='scale(1)'"
                                     onerror="this.src='https://dummyimage.com/600x600/dee2e6/6c757d.jpg'">
                            </a>
                            
                            <c:if test="${p.promotionPrice > 0}">
                                <div class="position-absolute top-0 end-0 m-2 badge bg-danger rounded-pill">Sale</div>
                            </c:if>

                            <div class="card-body text-center">
                                <h5 class="card-title mt-2">
                                    <a href="${pageContext.request.contextPath}/chitietsanpham?id=${p.id}" class="text-decoration-none text-dark fw-bold hover-primary">
                                        ${p.name}
                                    </a>
                                </h5>
                                
                                <div class="card-text mb-3">
                                    <c:choose>
                                        <c:when test="${p.promotionPrice > 0}">
                                            <span class="text-muted text-decoration-line-through small me-2">
                                                <fmt:formatNumber value="${p.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                            </span>
                                            <span class="text-danger fw-bold">
                                                <fmt:formatNumber value="${p.promotionPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-primary fw-bold">
                                                <fmt:formatNumber value="${p.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            
                            <div class="card-footer bg-white border-top-0 pb-4 text-center">
                                <a href="${pageContext.request.contextPath}/giohang?action=add&id=${p.id}" class="btn btn-outline-primary rounded-pill px-4 btn-sm">
                                    <i class="fas fa-cart-plus me-1"></i> Thêm vào giỏ
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                
                <c:if test="${empty listProduct}">
                    <div class="col-12 text-center py-5">
                        <p class="text-muted">Chưa có sản phẩm nào trong danh mục này.</p>
                    </div>
                </c:if>
            </div>
            
            <nav aria-label="Page navigation" class="mt-5">
                <ul class="pagination justify-content-center">
                    <li class="page-item disabled"><a class="page-link" href="#">Trước</a></li>
                    <li class="page-item active"><a class="page-link" href="#">1</a></li>
                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                    <li class="page-item"><a class="page-link" href="#">Sau</a></li>
                </ul>
            </nav>
        </div>
    </div>
</div>