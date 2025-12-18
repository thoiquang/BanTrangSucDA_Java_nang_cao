<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow border-0" style="border-radius: 15px; overflow: hidden;">
                <div class="card-header bg-dark text-white fw-bold d-flex justify-content-between">
                    <span><i class="fas fa-robot me-2"></i>Trợ lý ảo Gemini</span>
                    <a href="${pageContext.request.contextPath}/home" class="text-white text-decoration-none">&times;</a>
                </div>
                
                <div class="card-body" id="ai-box" style="height: 400px; overflow-y: auto; background: #fff; padding: 20px;">
                    <div class="d-flex justify-content-start mb-3">
                        <div class="bg-light border p-3 rounded" style="max-width: 85%;">
                            <strong>Gemini AI:</strong> Xin chào! Tôi có thể giúp gì cho bạn?
                        </div>
                    </div>
                </div>

                <div class="card-footer bg-white">
                    <div class="input-group shadow-sm rounded-pill overflow-hidden border">
                        <input type="text" id="aiInput" class="form-control border-0 ps-3" placeholder="Nhập câu hỏi..." onkeypress="if(event.keyCode==13) sendAI()">
                        <button class="btn btn-dark px-4" id="btnSend" onclick="sendAI()">
                            <i class="fas fa-paper-plane"></i>
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function sendAI() {
        var input = document.getElementById("aiInput");
        var btn = document.getElementById("btnSend");
        var box = document.getElementById("ai-box");
        var msg = input.value.trim();
        
        if(!msg) return;

        // Hiện tin nhắn người dùng
        box.innerHTML += '<div class="d-flex justify-content-end mb-3"><div class="bg-primary text-white p-3 rounded shadow-sm" style="max-width: 80%;">' + msg + '</div></div>';
        input.value = "";
        input.disabled = true;
        btn.disabled = true;

        // Hiện hiệu ứng loading
        var loadingId = "loading-" + Date.now();
        box.innerHTML += '<div class="d-flex justify-content-start mb-3" id="'+loadingId+'"><div class="bg-light border p-3 rounded text-muted shadow-sm"><em>AI đang trả lời...</em></div></div>';
        box.scrollTop = box.scrollHeight;

        var xhr = new XMLHttpRequest();
        xhr.open("POST", "${pageContext.request.contextPath}/trolyai", true);
        xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
        
        xhr.onload = function() {
            var loadingDiv = document.getElementById(loadingId);
            if(loadingDiv) loadingDiv.remove();
            input.disabled = false;
            btn.disabled = false;
            input.focus();

            if (this.status === 200) {
                var reply = this.responseText;
                // Hiển thị nội dung AI (CHỈ LÀ VĂN BẢN, KHÔNG CÒN BỊ LỒNG NAVBAR)
                box.innerHTML += '<div class="d-flex justify-content-start mb-3"><div class="bg-light border p-3 rounded shadow-sm" style="max-width: 85%;"><strong>Gemini AI:</strong><br>' + reply.replace(/\n/g, "<br>") + '</div></div>';
                box.scrollTop = box.scrollHeight;
            }
        };
        xhr.send("prompt=" + encodeURIComponent(msg));
    }
</script>