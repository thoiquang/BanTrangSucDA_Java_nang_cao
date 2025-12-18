<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<footer class="bg-dark text-white pt-5 pb-3 mt-5" style="position: relative; z-index: 1;">
    <div class="container">
        <div class="row">
            <div class="col-md-4 mb-4">
                <h5 class="text-uppercase fw-bold text-warning mb-3">Trang Sức HQ</h5>
                <p class="small text-white-50">Nơi tôn vinh vẻ đẹp của bạn bằng những món trang sức tinh xảo.</p>
                <div class="mt-3">
                    <a href="#" class="text-white me-3"><i class="fab fa-facebook-f"></i></a>
                    <a href="#" class="text-white me-3"><i class="fab fa-instagram"></i></a>
                </div>
            </div>
            
            <div class="col-md-2 mb-4">
                <h6 class="text-uppercase fw-bold mb-3">Khám Phá</h6>
                <ul class="list-unstyled small">
                    <li><a href="${pageContext.request.contextPath}/cuahang" class="text-white-50 text-decoration-none">Cửa hàng</a></li>
                    <li><a href="${pageContext.request.contextPath}/tintuc" class="text-white-50 text-decoration-none">Tin tức</a></li>
                </ul>
            </div>
            
            <div class="col-md-2 mb-4">
                <h6 class="text-uppercase fw-bold mb-3">Hỗ Trợ</h6>
                <ul class="list-unstyled small">
                    <li><a href="${pageContext.request.contextPath}/gioithieu" class="text-white-50 text-decoration-none">Về chúng tôi</a></li>
                </ul>
            </div>
            
            <div class="col-md-4 mb-4">
                <h6 class="text-uppercase fw-bold mb-3">Liên Hệ</h6>
                <ul class="list-unstyled small text-white-50">
                    <li class="mb-2"><i class="fas fa-phone me-2"></i> +84 865 912 812</li>
                </ul>
            </div>
        </div>
        <hr class="border-secondary my-4">
        <div class="row align-items-center">
            <div class="col-md-6 text-center text-md-start small text-white-50">
                &copy; 2025 <strong>Trang Sức HQ</strong>.
            </div>
            <div class="col-md-6 text-center text-md-end">
                <img src="https://dummyimage.com/200x30/343a40/6c757d&text=Payment" alt="Payment" style="opacity: 0.7;">
            </div>
        </div>
    </div>
</footer>

<style>
    /* Nút chat nổi - Sử dụng fixed và z-index cực cao */
    #hq-chat-btn {
        position: fixed !important;
        bottom: 25px !important;
        right: 25px !important;
        z-index: 2147483647 !important; /* Luôn nổi trên cùng */
        width: 60px;
        height: 60px;
        border-radius: 50%;
        background: #a37f59; /* Màu vàng đồng */
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        box-shadow: 0 5px 20px rgba(0,0,0,0.3);
        cursor: pointer;
        transition: transform 0.3s;
    }
    #hq-chat-btn:hover {
        transform: scale(1.1);
        background: #8c6b4a;
    }

    /* Menu Chat */
    #hq-chat-menu {
        display: none; /* Mặc định ẩn */
        position: fixed !important;
        bottom: 100px !important;
        right: 25px !important;
        z-index: 2147483647 !important;
        width: 300px;
        background: white;
        border-radius: 12px;
        box-shadow: 0 5px 25px rgba(0,0,0,0.2);
        overflow: hidden;
        border: 1px solid rgba(0,0,0,0.1);
    }
    
    .hq-chat-header {
        background: #212529;
        color: white;
        padding: 12px 15px;
        font-weight: bold;
        display: flex; 
        justify-content: space-between; 
        align-items: center;
    }
    .hq-chat-body { padding: 15px; }
    .hq-chat-item {
        display: flex; align-items: center;
        padding: 12px; margin-bottom: 8px;
        background: #f8f9fa; border: 1px solid #eee; border-radius: 8px;
        text-decoration: none !important; color: #333; font-weight: 600;
    }
    .hq-chat-item:hover { background: #fff3cd; color: #a37f59; border-color: #a37f59; }
</style>

<div id="hq-chat-btn" onclick="toggleHQChat()">
    <i class="fas fa-comments fa-2x"></i>
</div>

<div id="hq-chat-menu">
    <div class="hq-chat-header">
        <span>Hỗ trợ khách hàng</span>
        <span onclick="toggleHQChat()" style="cursor: pointer;">&times;</span>
    </div>
    <div class="hq-chat-body">
        <p class="small text-muted mb-3 text-center">Chào bạn! Bạn cần hỗ trợ gì?</p>
        
        <a href="${pageContext.request.contextPath}/tinnhan" class="hq-chat-item">
            <i class="fas fa-user-tie me-3 fs-4 text-primary"></i> Chat với Nhân viên
        </a>
        
        <a href="${pageContext.request.contextPath}/trolyai" class="hq-chat-item">
            <i class="fas fa-robot me-3 fs-4 text-success"></i> Hỏi Trợ lý AI (Gemini)
        </a>
    </div>
</div>

<script>
    function toggleHQChat() {
        var menu = document.getElementById("hq-chat-menu");
        if (menu.style.display === "block") {
            menu.style.display = "none";
        } else {
            menu.style.display = "block";
        }
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/scripts.js"></script>
</body>
</html>