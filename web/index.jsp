<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang Chủ - Trang Sức Cao Cấp</title>
    <jsp:include page="inc/header.jsp" /> 
</head>
<body>

    <div id="heroCarousel" class="carousel slide" data-bs-ride="carousel">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
            <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
        </div>
        <div class="carousel-inner">
            <div class="carousel-item active">
                <img src="assets/images/banner_slide_1.png" class="d-block w-100" alt="Bộ Sưu Tập Nhẫn Cưới"> 
                <div class="carousel-caption d-none d-md-block">
                    <h1 class="fw-bold text-white">Sắc Đẹp Vĩnh Cửu</h1>
                    <p>Khám phá bộ sưu tập trang sức mới nhất, chế tác tinh xảo.</p>
                    <a href="CuaHangServlet" class="btn btn-lg btn-warning mt-3">Mua Ngay</a>
                </div>
            </div>
            <div class="carousel-item">
                <img src="assets/images/banner_slide_2.png" class="d-block w-100" alt="Bông Tai Kim Cương">
                <div class="carousel-caption d-none d-md-block">
                    <h1 class="fw-bold text-white">Ưu Đãi Đặc Biệt</h1>
                    <p>Giảm giá 15% cho tất cả sản phẩm Dây Chuyền trong tháng này.</p>
                    <a href="CuaHangServlet" class="btn btn-lg btn-warning mt-3">Xem Chi Tiết</a>
                </div>
            </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>
    

    <main class="container my-5">
        
        <section class="text-center py-5">
            <h2 class="fw-bold mb-4 text-primary">Về Chúng Tôi</h2>
            <p class="lead text-muted">Trang Sức HQ tự hào là nơi cung cấp các sản phẩm trang sức cao cấp, được chế tác thủ công bởi những nghệ nhân hàng đầu. Chúng tôi cam kết mang đến vẻ đẹp sang trọng và giá trị vĩnh cửu. Chúng tôi đã có mặt trên thị trường hơn 10 năm và phục vụ hàng ngàn khách hàng hài lòng.</p>
            <div class="text-center mt-4">
                <a href="GioiThieuServlet" class="btn btn-outline-primary">Xem Thêm <i class="fas fa-arrow-right"></i></a>
            </div>
        </section>

        <hr>

        <section class="py-5">
            <h2 class="fw-bold mb-5 text-center text-primary">Sản Phẩm Chúng Tôi</h2>
            <div class="row">
                <div class="col-lg-3 col-md-6 mb-4">
                    <div class="card h-100 product-card shadow-sm">
                        <img src="assets/images/product_ring_1.png" class="card-img-top p-3" alt="Nhẫn Nữ Kim Cương">
                        <div class="card-body text-center">
                            <h5 class="card-title text-truncate">Nhẫn Nữ Kim Cương Tinh Xảo</h5>
                            <p class="card-text text-danger fw-bold">15.000.000 VNĐ</p>
                            <a href="ChiTietSanPhamServlet?id=1" class="btn btn-outline-primary btn-sm me-2">Xem Chi Tiết</a>
                            <button class="btn btn-primary btn-sm"><i class="fas fa-cart-plus"></i></button>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6 mb-4">
                    <div class="card h-100 product-card shadow-sm">
                        <img src="assets/images/product_necklace_2.png" class="card-img-top p-3" alt="Dây Chuyền Ngọc Trai">
                        <div class="card-body text-center">
                            <h5 class="card-title text-truncate">Dây Chuyền Ngọc Trai Ánh Vàng</h5>
                            <p class="card-text text-danger fw-bold">5.500.000 VNĐ</p>
                            <a href="ChiTietSanPhamServlet?id=2" class="btn btn-outline-primary btn-sm me-2">Xem Chi Tiết</a>
                            <button class="btn btn-primary btn-sm"><i class="fas fa-cart-plus"></i></button>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6 mb-4">
                    <div class="card h-100 product-card shadow-sm">
                        <img src="assets/images/product_earring_3.png" class="card-img-top p-3" alt="Bông Tai Kim Cương">
                        <div class="card-body text-center">
                            <h5 class="card-title text-truncate">Bông Tai Ruby Sang Trọng</h5>
                            <p class="card-text text-danger fw-bold">8.200.000 VNĐ</p>
                            <a href="ChiTietSanPhamServlet?id=3" class="btn btn-outline-primary btn-sm me-2">Xem Chi Tiết</a>
                            <button class="btn btn-primary btn-sm"><i class="fas fa-cart-plus"></i></button>
                        </div>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6 mb-4">
                    <div class="card h-100 product-card shadow-sm">
                        <img src="assets/images/product_bracelet_4.png" class="card-img-top p-3" alt="Lắc Tay Vàng Trắng">
                        <div class="card-body text-center">
                            <h5 class="card-title text-truncate">Lắc Tay Vàng Trắng Tinh Tế</h5>
                            <p class="card-text text-danger fw-bold">12.800.000 VNĐ</p>
                            <a href="ChiTietSanPhamServlet?id=4" class="btn btn-outline-primary btn-sm me-2">Xem Chi Tiết</a>
                            <button class="btn btn-primary btn-sm"><i class="fas fa-cart-plus"></i></button>
                        </div>
                    </div>
                </div>
                
            </div>
            
            <div class="text-center mt-5">
                <a href="CuaHangServlet" class="btn btn-lg btn-success">Xem Toàn Bộ Cửa Hàng <i class="fas fa-arrow-right"></i></a>
            </div>
        </section>
        
        <hr>

        <section class="py-5 text-center">
            <h2 class="fw-bold mb-5 text-primary">Dịch Vụ Độc Quyền</h2>
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="p-4 border rounded shadow-hover">
                        <i class="fas fa-ring fa-3x text-warning mb-3"></i>
                        <h4 class="fw-bold">Thiết Kế Theo Yêu Cầu</h4>
                        <p class="text-muted">Biến ý tưởng của bạn thành hiện thực với dịch vụ chế tác cá nhân hóa.</p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="p-4 border rounded shadow-hover">
                        <i class="fas fa-shield-alt fa-3x text-warning mb-3"></i>
                        <h4 class="fw-bold">Bảo Hành Vĩnh Viễn</h4>
                        <p class="text-muted">Yên tâm tuyệt đối với chính sách bảo hành, làm sạch trọn đời.</p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="p-4 border rounded shadow-hover">
                        <i class="fas fa-truck fa-3x text-warning mb-3"></i>
                        <h4 class="fw-bold">Giao Hàng Miễn Phí</h4>
                        <p class="text-muted">Miễn phí vận chuyển toàn quốc cho tất cả đơn hàng.</p>
                    </div>
                </div>
            </div>
             <div class="text-center mt-4">
                <a href="GioiThieuServlet#dichvu" class="btn btn-outline-primary">Xem Chi Tiết Dịch Vụ <i class="fas fa-arrow-right"></i></a>
            </div>
        </section>

    </main>

    <jsp:include page="inc/footer.jsp" />

</body>
</html>