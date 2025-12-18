<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-10 col-lg-8">
            <div class="card shadow-lg border-0" style="border-radius: 15px; overflow: hidden;">
                <div class="card-header bg-primary text-white py-3 d-flex justify-content-between align-items-center">
                    <h5 class="mb-0 fw-bold">
                        <i class="fas fa-headset me-2"></i> Chat với Nhân viên
                    </h5>
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-light rounded-pill px-3 fw-bold text-primary">
                        <i class="fas fa-times"></i> Đóng
                    </a>
                </div>

                <div class="card-body" id="chat-box" style="height: 480px; overflow-y: auto; background-color: #f8f9fa; padding: 25px;">
                    <c:forEach var="m" items="${listMsg}">
                        <div class="d-flex mb-3 ${m.adminReply ? 'justify-content-start' : 'justify-content-end'}">
                            <div class="${m.adminReply ? 'bg-white text-dark border' : 'bg-primary text-white'} p-3 shadow-sm" 
                                 style="max-width: 75%; border-radius: 15px;">
                                <div class="small fw-bold mb-1" style="font-size: 0.7rem; opacity: 0.8;">
                                    ${m.adminReply ? 'Hỗ trợ viên' : 'Bạn'}
                                </div>
                                <div style="word-wrap: break-word;">${m.message}</div>
                                <div class="text-end mt-1" style="font-size: 0.6rem; opacity: 0.6;">
                                    <fmt:formatDate value="${m.createdAt}" pattern="HH:mm"/>
                                </div>
                            </div>
                        </div>
                    </c:forEach>

                    <c:if test="${empty listMsg}">
                        <div id="welcome-msg" class="text-center text-muted mt-5">
                            <i class="fas fa-comments fa-3x mb-3 opacity-25"></i>
                            <p>Xin chào! Chúng tôi có thể giúp gì cho bạn?</p>
                        </div>
                    </c:if>
                </div>

                <div class="card-footer bg-white border-top-0 p-3">
                    <form id="chatForm" onsubmit="return sendMessage(event)">
                        <div class="input-group shadow-sm rounded-pill overflow-hidden border">
                            <input type="text" id="chatInput" name="message" class="form-control border-0 bg-light ps-4 py-2" 
                                   placeholder="Nhập tin nhắn..." required autocomplete="off">
                            <button type="submit" class="btn btn-primary px-4">
                                <i class="fas fa-paper-plane"></i>
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    var chatBox = document.getElementById("chat-box");
    // Cuộn xuống cuối khi mới vào
    window.onload = function() {
        chatBox.scrollTop = chatBox.scrollHeight;
    };

    function sendMessage(e) {
        e.preventDefault();
        var input = document.getElementById("chatInput");
        var msg = input.value.trim();
        if(!msg) return false;

        var xhr = new XMLHttpRequest();
        xhr.open("POST", "${pageContext.request.contextPath}/tinnhan", true);
        xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
        xhr.onload = function() {
            if (this.status === 200) {
                input.value = "";
                loadMessages(); // Load ngay lập tức
            } else {
                console.error("Lỗi gửi tin: " + this.status);
            }
        };
        xhr.send("message=" + encodeURIComponent(msg));
        return false;
    }

    function loadMessages() {
        var xhr = new XMLHttpRequest();
        xhr.open("GET", "${pageContext.request.contextPath}/tinnhan?action=get_messages", true);
        xhr.onload = function() {
            if (this.status === 200) {
                try {
                    var msgs = JSON.parse(this.responseText);
                    var html = "";
                    
                    if (msgs.length > 0 && document.getElementById("welcome-msg")) {
                        document.getElementById("welcome-msg").style.display = 'none';
                    }

                    msgs.forEach(function(m) {
                        // Logic kiểm tra người gửi
                        var isReply = m.isAdminReply; 
                        var align = isReply ? "justify-content-start" : "justify-content-end";
                        var bg = isReply ? "bg-white text-dark border" : "bg-primary text-white";
                        var name = isReply ? "Hỗ trợ viên" : "Bạn";
                        
                        html += '<div class="d-flex mb-3 ' + align + '">';
                        html += '<div class="' + bg + ' p-3 shadow-sm" style="max-width: 75%; border-radius: 15px;">';
                        html += '<div class="small fw-bold mb-1" style="font-size: 0.7rem; opacity: 0.8;">' + name + '</div>';
                        html += '<div style="word-wrap: break-word;">' + m.message + '</div>';
                        html += '<div class="text-end mt-1" style="font-size: 0.6rem; opacity: 0.6;">' + m.createdAt + '</div>';
                        html += '</div></div>';
                    });

                    // Logic giữ vị trí cuộn thông minh
                    var isAtBottom = chatBox.scrollHeight - chatBox.clientHeight <= chatBox.scrollTop + 100;
                    chatBox.innerHTML = html;
                    if (isAtBottom) {
                        chatBox.scrollTop = chatBox.scrollHeight;
                    }
                } catch (e) {
                    console.error("Lỗi parse JSON: ", e);
                }
            }
        };
        xhr.send();
    }

    // Load tin nhắn mỗi 2 giây
    setInterval(loadMessages, 2000);
</script>