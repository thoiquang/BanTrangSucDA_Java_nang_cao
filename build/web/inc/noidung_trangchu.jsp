<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container-fluid pt-5">
    <div class="text-center mb-4">
        <h2 class="section-title px-5"><span class="px-2">SẢN PHẨM NỔI BẬT</span></h2>
    </div>

    <div class="container">
        <div id="featuredProductCarousel" class="carousel slide" data-bs-ride="carousel">
            
            <div class="carousel-inner">
                <c:forEach items="${listFeaturedProducts}" var="p" varStatus="status">
                    
                    <c:if test="${status.index % 4 == 0}">
                        <div class="carousel-item ${status.index == 0 ? 'active' : ''}">
                            <div class="row px-xl-5 pb-3">
                    </c:if>

                    <div class="col-lg-3 col-md-6 col-sm-12 pb-1">
                        <div class="card product-item border-0 mb-4 shadow-sm h-100">
                            <div class="card-header product-img position-relative overflow-hidden bg-transparent border p-0">
                                <a href="${pageContext.request.contextPath}/chitietsanpham?id=${p.id}">
                                    <img class="img-fluid w-100" src="${pageContext.request.contextPath}/assets/images/${p.image}" 
                                         style="height: 250px; object-fit: cover;"
                                         onerror="this.src='https://dummyimage.com/250x250/dee2e6/6c757d.jpg'">
                                </a>
                                <c:if test="${p.promotionPrice > 0}">
                                    <div class="position-absolute top-0 end-0 m-2 badge bg-danger rounded-pill">Hot</div>
                                </c:if>
                            </div>
                            <div class="card-body border-left border-right text-center p-0 pt-4 pb-3">
                                <h6 class="text-truncate mb-3 px-2">${p.name}</h6>
                                <div class="d-flex justify-content-center">
                                    <c:choose>
                                        <c:when test="${p.promotionPrice > 0}">
                                            <h6 class="text-muted ml-2"><del><fmt:formatNumber value="${p.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></del></h6>
                                            <h6 class="text-danger fw-bold ml-2 ms-2"><fmt:formatNumber value="${p.promotionPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/></h6>
                                        </c:when>
                                        <c:otherwise>
                                            <h6 class="text-primary fw-bold"><fmt:formatNumber value="${p.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></h6>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                            
                            <div class="card-footer d-flex justify-content-center bg-light border gap-2 py-3">
                                <a href="${pageContext.request.contextPath}/giohang?action=add&id=${p.id}" class="btn btn-outline-primary btn-sm rounded-circle" title="Thêm vào giỏ" style="width: 35px; height: 35px; display: flex; align-items: center; justify-content: center;">
                                    <i class="fas fa-cart-plus"></i>
                                </a>
                                <a href="${pageContext.request.contextPath}/giohang?action=add&id=${p.id}&mode=buy_now" class="btn btn-primary btn-sm rounded-pill px-3 d-flex align-items-center">
                                    Mua ngay
                                </a>
                            </div>
                        </div>
                    </div>

                    <c:if test="${(status.index + 1) % 4 == 0 || status.last}">
                            </div> </div> </c:if>

                </c:forEach>
            </div>
            
            <button class="carousel-control-prev" type="button" data-bs-target="#featuredProductCarousel" data-bs-slide="prev" style="width: 5%; justify-content: flex-start;">
                <span class="carousel-control-prev-icon bg-dark rounded-circle p-3" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#featuredProductCarousel" data-bs-slide="next" style="width: 5%; justify-content: flex-end;">
                <span class="carousel-control-next-icon bg-dark rounded-circle p-3" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </div>
</div>