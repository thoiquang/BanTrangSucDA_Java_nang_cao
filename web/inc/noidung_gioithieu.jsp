<%@page contentType="text/html" pageEncoding="UTF-8"%>

<div class="bg-light py-5 mb-5 text-center" style="background-image: url('${pageContext.request.contextPath}/assets/images/banner1.jpg'); background-size: cover; background-position: center; position: relative;">
    <div style="background: rgba(0,0,0,0.5); position: absolute; top: 0; left: 0; width: 100%; height: 100%;"></div>
    <div class="container position-relative text-white" style="z-index: 1;">
        <h1 class="display-4 fw-bold">Về Chúng Tôi</h1>
        <p class="lead mb-0">Hành trình mang đến vẻ đẹp vĩnh cửu</p>
    </div>
</div>

<div class="container my-5">
    <div class="row align-items-center mb-5">
        <div class="col-lg-6">
            <img src="${pageContext.request.contextPath}/assets/images/about_story.jpg" class="img-fluid rounded shadow" alt="Câu chuyện thương hiệu" onerror="this.src='https://dummyimage.com/600x400/dee2e6/6c757d.jpg'">
        </div>
        <div class="col-lg-6 ps-lg-5 mt-4 mt-lg-0">
            <h2 class="fw-bold text-primary mb-3">Câu Chuyện Của HQ Jewelry</h2>
            <p class="text-muted">Được thành lập vào năm 2010, HQ Jewelry bắt đầu từ niềm đam mê cháy bỏng với những viên đá quý và nghệ thuật chế tác kim hoàn thủ công. Chúng tôi tin rằng mỗi món trang sức không chỉ là phụ kiện, mà còn là câu chuyện, là kỷ niệm và là di sản.</p>
            <p class="text-muted">Với hơn 10 năm kinh nghiệm, chúng tôi tự hào mang đến cho khách hàng những sản phẩm tinh xảo nhất, được kiểm định nghiêm ngặt về chất lượng và nguồn gốc.</p>
        </div>
    </div>

    <hr class="my-5 opacity-25">

    <div class="text-center mb-5">
        <h2 class="fw-bold mb-4">Giá Trị Cốt Lõi</h2>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="p-4 border rounded-3 h-100 shadow-sm">
                    <i class="fas fa-gem fa-3x text-primary mb-3"></i>
                    <h4 class="fw-bold">Chất Lượng Đỉnh Cao</h4>
                    <p class="text-muted small">Cam kết sử dụng vàng, bạc và đá quý đúng tuổi, có giấy kiểm định rõ ràng.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="p-4 border rounded-3 h-100 shadow-sm">
                    <i class="fas fa-hands-helping fa-3x text-primary mb-3"></i>
                    <h4 class="fw-bold">Tận Tâm Phục Vụ</h4>
                    <p class="text-muted small">Khách hàng là trung tâm. Chúng tôi luôn lắng nghe và thấu hiểu nhu cầu của bạn.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="p-4 border rounded-3 h-100 shadow-sm">
                    <i class="fas fa-pencil-ruler fa-3x text-primary mb-3"></i>
                    <h4 class="fw-bold">Thiết Kế Độc Bản</h4>
                    <p class="text-muted small">Đội ngũ thiết kế sáng tạo, mang đến những mẫu trang sức không đụng hàng.</p>
                </div>
            </div>
        </div>
    </div>
</div>