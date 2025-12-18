<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container my-5">
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted">Trang chủ</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/cuahang" class="text-decoration-none text-muted">Cửa hàng</a></li>
            <li class="breadcrumb-item active" aria-current="page">${p.name}</li>
        </ol>
    </nav>

    <div class="row g-5">
        <div class="col-md-6">
            <div class="card border-0 shadow-sm">
                <img src="${pageContext.request.contextPath}/assets/images/${p.image}" class="img-fluid rounded w-100" alt="${p.name}" onerror="this.src='https://dummyimage.com/600x600/dee2e6/6c757d.jpg&text=No+Image'">
            </div>
        </div>

        <div class="col-md-6">
            <h2 class="fw-bold text-dark mb-2">${p.name}</h2>
            <p class="text-muted small">Mã SP: <strong>#${p.id}</strong> | Tình trạng: <span class="text-success fw-bold">${p.quantity > 0 ? 'Còn hàng' : 'Hết hàng'}</span></p>
            
            <div class="my-3">
                <c:choose>
                    <c:when test="${p.promotionPrice > 0}">
                        <span class="text-decoration-line-through text-muted fs-5 me-2"><fmt:formatNumber value="${p.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                        <span class="text-danger fw-bold fs-1"><fmt:formatNumber value="${p.promotionPrice}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                    </c:when>
                    <c:otherwise>
                        <span class="text-primary fw-bold fs-1"><fmt:formatNumber value="${p.price}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="d-flex gap-3 mb-4">
                <a href="${pageContext.request.contextPath}/giohang?action=add&id=${p.id}&mode=buy_now" class="btn btn-primary btn-lg flex-grow-1 shadow-sm fw-bold py-3 text-uppercase">MUA NGAY</a>
                <a href="${pageContext.request.contextPath}/giohang?action=add&id=${p.id}" class="btn btn-outline-primary btn-lg flex-grow-1 shadow-sm fw-bold py-3 text-uppercase"><i class="fas fa-cart-plus me-2"></i> Thêm vào giỏ</a>
            </div>

            <div class="bg-light p-3 rounded mb-4">
                <h6 class="fw-bold text-uppercase border-bottom pb-2 mb-2"><i class="fas fa-info-circle me-1"></i> Thông tin sản phẩm</h6>
                <div class="text-muted">${not empty p.longDescription ? p.longDescription : p.shortDescription}</div>
            </div>
        </div>
    </div>

    <div class="mt-5">
        <h4 class="fw-bold border-bottom pb-2 mb-4 text-uppercase">
            <i class="fas fa-comments me-2"></i>Đánh Giá Từ Khách Hàng
        </h4>
        
        <div class="row">
            <div class="col-md-12">
                <c:if test="${empty listReviews}">
                    <div class="alert alert-light text-center text-muted border border-dashed py-4">
                        <i class="far fa-comment-dots fa-2x mb-2"></i><br>
                        Chưa có đánh giá nào.
                    </div>
                </c:if>

                <c:forEach var="r" items="${listReviews}">
                    <div class="card mb-3 shadow-sm border-0 bg-light">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center mb-2">
                                <div class="d-flex align-items-center">
                                    <div class="bg-secondary text-white rounded-circle d-flex justify-content-center align-items-center me-2 shadow-sm" style="width: 40px; height: 40px; font-weight: bold;">
                                        ${r.userFullName != null && r.userFullName.length() > 0 ? r.userFullName.charAt(0) : 'U'}
                                    </div>
                                    <div>
                                        <h6 class="mb-0 fw-bold">${r.userFullName}</h6>
                                        <small class="text-muted" style="font-size: 0.8rem;">
                                            <i class="far fa-clock me-1"></i> <fmt:formatDate value="${r.createdAt}" pattern="dd/MM/yyyy HH:mm"/>
                                        </small>
                                    </div>
                                </div>
                                <div class="text-warning">
                                    <c:forEach begin="1" end="${r.rating}"><i class="fas fa-star"></i></c:forEach>
                                    <c:forEach begin="1" end="${5 - r.rating}"><i class="far fa-star"></i></c:forEach>
                                </div>
                            </div>
                            <p class="card-text mb-0 ps-5 text-dark" style="white-space: pre-line;">${r.comment}</p>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>