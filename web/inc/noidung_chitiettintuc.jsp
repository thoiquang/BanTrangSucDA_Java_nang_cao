<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-lg-8 col-md-10">
            <nav aria-label="breadcrumb" class="mb-4">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home" class="text-decoration-none text-muted">Trang chủ</a></li>
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/tintuc" class="text-decoration-none text-muted">Tin tức</a></li>
                    <li class="breadcrumb-item active text-dark" aria-current="page">Chi tiết</li>
                </ol>
            </nav>

            <h1 class="fw-bold mb-3 lh-base text-primary">${news.title}</h1>
            
            <div class="d-flex align-items-center text-muted mb-4 pb-3 border-bottom">
                <div class="me-4">
                    <i class="far fa-calendar-alt me-2"></i>
                    <fmt:formatDate value="${news.createdDate}" pattern="dd 'tháng' MM, yyyy" />
                </div>
                <div>
                    <i class="far fa-user me-2"></i>
                    ${news.author != null ? news.author : 'Ban biên tập'}
                </div>
            </div>

            <div class="mb-5">
                <img src="${pageContext.request.contextPath}/assets/images/${news.image}" 
                     class="img-fluid rounded w-100 shadow-sm" 
                     alt="${news.title}"
                     style="max-height: 500px; object-fit: cover;"
                     onerror="this.src='https://dummyimage.com/800x400/dee2e6/6c757d.jpg&text=HQ+Jewelry'">
            </div>

            <div class="article-content fs-5 text-dark" style="line-height: 1.8; text-align: justify; white-space: pre-line;">
                ${news.content}
            </div>

            <div class="bg-light p-4 rounded mt-5 border-start border-4 border-primary shadow-sm">
                <h5 class="fw-bold mb-3">Bạn thấy bài viết này hữu ích?</h5>
                <p class="mb-3 text-muted">Hãy ghé thăm cửa hàng của chúng tôi để khám phá những mẫu trang sức tuyệt đẹp được nhắc đến trong bài viết.</p>
                <a href="${pageContext.request.contextPath}/cuahang" class="btn btn-primary rounded-pill px-4 fw-bold">
                    <i class="fas fa-gem me-2"></i> Xem Cửa Hàng Ngay
                </a>
            </div>
        </div>
    </div>
</div>