<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div id="heroCarousel" class="carousel slide shadow-sm" data-bs-ride="carousel">
    <div class="carousel-indicators">
        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active"></button>
        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1"></button>
        <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2"></button>
    </div>
    <div class="carousel-inner">
        <div class="carousel-item active">
            <img src="${pageContext.request.contextPath}/assets/images/banner1.jpg" class="d-block w-100" alt="Bộ Sưu Tập Mùa Cưới" onerror="this.src='https://dummyimage.com/1200x500/dee2e6/6c757d.jpg&text=Banner+1'">
            <div class="carousel-caption d-none d-md-block bg-dark bg-opacity-50 rounded p-3">
                <h2 class="fw-bold text-warning">KHOẢNH KHẮC VĨNH CỬU</h2>
                <p>Bộ sưu tập nhẫn cưới kim cương tinh tế.</p>
                <a href="${pageContext.request.contextPath}/cuahang" class="btn btn-outline-light mt-2">Xem Ngay</a>
            </div>
        </div>
        <div class="carousel-item">
            <img src="${pageContext.request.contextPath}/assets/images/banner2.jpg" class="d-block w-100" alt="Trang Sức Vàng" onerror="this.src='https://dummyimage.com/1200x500/dee2e6/6c757d.jpg&text=Banner+2'">
            <div class="carousel-caption d-none d-md-block bg-dark bg-opacity-50 rounded p-3">
                <h2 class="fw-bold text-warning">SANG TRỌNG & QUÝ PHÁI</h2>
                <p>Khẳng định đẳng cấp với dây chuyền vàng 24K.</p>
                <a href="${pageContext.request.contextPath}/cuahang" class="btn btn-outline-light mt-2">Mua Sắm</a>
            </div>
        </div>
        <div class="carousel-item">
            <img src="${pageContext.request.contextPath}/assets/images/banner3.jpg" class="d-block w-100" alt="Khuyến Mãi" onerror="this.src='https://dummyimage.com/1200x500/dee2e6/6c757d.jpg&text=Banner+3'">
        </div>
    </div>
    <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev"><span class="carousel-control-prev-icon"></span></button>
    <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next"><span class="carousel-control-next-icon"></span></button>
</div>