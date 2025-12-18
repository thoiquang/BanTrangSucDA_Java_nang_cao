<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    .payment-box { max-width: 500px; margin: 50px auto; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); text-align: center; }
    .qr-code { width: 250px; height: 250px; object-fit: contain; margin: 20px 0; border: 1px solid #eee; padding: 10px; border-radius: 10px; }
    .timer { font-size: 1.5rem; font-weight: bold; color: #dc3545; margin: 15px 0; }
    .loader { border: 5px solid #f3f3f3; border-top: 5px solid #0d6efd; border-radius: 50%; width: 40px; height: 40px; animation: spin 1s linear infinite; margin: 10px auto; display: none; }
    @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
    .expired-overlay { position: absolute; top: 0; left: 0; width: 100%; height: 100%; background: rgba(255,255,255,0.9); display: none; flex-direction: column; justify-content: center; align-items: center; border-radius: 15px; z-index: 10; }
</style>

<%
    // Lấy thông tin từ request (do form ở bước trước gửi sang)
    String amount = request.getParameter("amount");
    String bank = request.getParameter("nganhang");
    if(amount == null || amount.isEmpty()) amount = "0";
    if(bank == null) bank = "VNPAY";
%>

<div class="container my-5">
    <div class="payment-box position-relative">
        
        <div id="expired-msg" class="expired-overlay">
            <i class="fas fa-clock fa-3x text-secondary mb-3"></i>
            <h3 class="text-secondary">Mã QR đã hết hiệu lực</h3>
            <p>Vui lòng tạo giao dịch mới.</p>
            <a href="${pageContext.request.contextPath}/taikhoan?action=naptien" class="btn btn-primary mt-3">Quay lại</a>
        </div>

        <h4 class="fw-bold text-uppercase mb-1">Cổng Thanh Toán</h4>
        <p class="text-muted">Đang kết nối tới <strong><%= bank %></strong></p>
        
        <div class="alert alert-info py-2">
            Số tiền cần thanh toán: <strong class="fs-5 text-primary"><%= amount %> đ</strong>
        </div>

        <p class="mb-0">Vui lòng quét mã bên dưới để hoàn tất:</p>
        
        <img src="https://api.qrserver.com/v1/create-qr-code/?size=250x250&data=Nạp<%=amount%>VND_VàoVíHQ" class="qr-code" alt="QR Code">
        
        <div class="timer">
            <i class="far fa-clock"></i> <span id="countdown">05:00</span>
        </div>

        <div id="status-text" class="fw-bold text-primary mb-3">Đang chờ tín hiệu ngân hàng...</div>
        <div class="loader" id="spinner"></div>

        <hr>
        <div class="d-grid gap-2">
            <button onclick="simulateSuccess()" class="btn btn-success" id="btn-success">
                <i class="fas fa-check-circle me-2"></i> [Giả lập] Đã thanh toán thành công
            </button>
            <button onclick="simulateFail()" class="btn btn-outline-secondary" id="btn-fail">
                <i class="fas fa-times me-2"></i> Hủy giao dịch
            </button>
        </div>
    </div>
</div>

<script>
    var amount = "<%= amount %>";
    var contextPath = "${pageContext.request.contextPath}";
    
    // 1. Đếm ngược 5 phút (300 giây)
    var timeLeft = 300; 
    var timerId = setInterval(function() {
        if (timeLeft <= 0) {
            clearInterval(timerId);
            document.getElementById("expired-msg").style.display = "flex";
            document.getElementById("btn-success").disabled = true;
            document.getElementById("btn-fail").disabled = true;
        } else {
            var minutes = Math.floor(timeLeft / 60);
            var seconds = timeLeft % 60;
            seconds = seconds < 10 ? '0' + seconds : seconds;
            document.getElementById("countdown").innerText = "0" + minutes + ":" + seconds;
            timeLeft--;
        }
    }, 1000);

    // 2. Xử lý khi thành công (Chờ 3s rồi gọi Servlet cộng tiền)
    function simulateSuccess() {
        document.getElementById("btn-success").disabled = true;
        document.getElementById("btn-fail").disabled = true;
        document.getElementById("spinner").style.display = "block";
        
        var status = document.getElementById("status-text");
        status.innerHTML = "Giao dịch THÀNH CÔNG! Đang chuyển hướng...";
        status.className = "fw-bold text-success mb-3";

        setTimeout(function() {
            // Gọi về Servlet TaiKhoanServlet với action xác nhận
            window.location.href = contextPath + "/taikhoan?action=xacnhan_naptien&status=success&amount=" + amount;
        }, 3000);
    }

    // 3. Xử lý khi thất bại
    function simulateFail() {
        window.location.href = contextPath + "/taikhoan?action=xacnhan_naptien&status=fail";
    }
</script>