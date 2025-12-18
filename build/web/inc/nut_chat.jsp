<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
    /* Nút tròn nổi */
    .chat-widget-btn {
        position: fixed;
        bottom: 30px;
        right: 30px;
        z-index: 2147483647; /* Mức cao nhất có thể để không bị che */
        width: 65px;
        height: 65px;
        border-radius: 50%;
        background: linear-gradient(135deg, #a37f59, #8c6b4a); /* Màu vàng đồng chủ đạo */
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        box-shadow: 0 4px 15px rgba(0,0,0,0.4);
        cursor: pointer;
        transition: all 0.3s ease;
        animation: pulse 2s infinite;
    }
    
    .chat-widget-btn:hover {
        transform: scale(1.1);
        box-shadow: 0 6px 20px rgba(0,0,0,0.5);
    }

    /* Hiệu ứng nhịp đập thu hút chú ý */
    @keyframes pulse {
        0% { box-shadow: 0 0 0 0 rgba(163, 127, 89, 0.7); }
        70% { box-shadow: 0 0 0 15px rgba(163, 127, 89, 0); }
        100% { box-shadow: 0 0 0 0 rgba(163, 127, 89, 0); }
    }

    /* Menu Chat Popup */
    .chat-popup {
        display: none;
        position: fixed;
        bottom: 110px;
        right: 30px;
        z-index: 2147483647;
        width: 320px;
        background: white;
        border-radius: 15px;
        box-shadow: 0 5px 25px rgba(0,0,0,0.2);
        overflow: hidden;
        border: 1px solid rgba(0,0,0,0.1);
        animation: slideUp 0.3s ease-out;
    }

    @keyframes slideUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .chat-header {
        background: #212529; /* Màu tối sang trọng */
        color: white;
        padding: 15px;
        font-weight: bold;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .chat-body {
        padding: 20px;
        background: #fff;
    }

    .chat-option { 
        display: flex;
        align-items: center;
        padding: 15px;
        margin-bottom: 10px; 
        background: #f8f9fa;
        border-radius: 10px;
        text-decoration: none;
        color: #333;
        font-weight: 600;
        border: 1px solid #eee;
        transition: all 0.2s;
    }
    
    .chat-option:hover {
        background: #fff3cd; /* Màu nền vàng nhạt khi hover */
        border-color: #a37f59;
        color: #8c6b4a;
        transform: translateX(5px);
    }
    
    .chat-option i {
        font-size: 1.5rem;
        width: 40px;
        text-align: center;
    }
</style>

<div class="chat-widget-btn" onclick="toggleChat()" title="Hỗ trợ khách hàng">
    <i class="fas fa-comments fa-2x"></i>
</div>

<div class="chat-popup" id="chatPopup">
    <div class="chat-header">
        <span><i class="fas fa-headset me-2"></i>Trung Tâm Hỗ Trợ</span>
        <span style="cursor:pointer; opacity: 0.8;" onclick="toggleChat()"><i class="fas fa-times fa-lg"></i></span>
    </div>
    <div class="chat-body">
        <p class="small text-muted mb-3 text-center">Xin chào! Chúng tôi có thể giúp gì cho bạn?</p>
        
        <a href="${pageContext.request.contextPath}/tinnhan" class="chat-option">
            <i class="fas fa-user-tie text-primary"></i> 
            <div>
                <div>Chat với Nhân viên</div>
                <div class="small fw-normal text-muted">Tư vấn trực tiếp 24/7</div>
            </div>
        </a>
        
        <a href="${pageContext.request.contextPath}/trolyai" class="chat-option">
            <i class="fas fa-robot text-success"></i>
            <div>
                <div>Hỏi Trợ lý AI (Gemini)</div>
                <div class="small fw-normal text-muted">Trả lời tự động ngay lập tức</div>
            </div>
        </a>
    </div>
</div>

<script>
    function toggleChat() {
        var p = document.getElementById("chatPopup");
        if (p.style.display === "block") {
            p.style.display = "none";
        } else {
            p.style.display = "block";
        }
    }
</script>