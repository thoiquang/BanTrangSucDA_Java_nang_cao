<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<div class="container-fluid px-4 h-100">
    <div class="d-flex justify-content-between align-items-center mt-3 mb-3">
        <h4>Chat với: <span class="text-primary">${chatUser.fullName}</span></h4>
        <a href="${pageContext.request.contextPath}/admin/tinnhan" class="btn btn-secondary">Quay lại</a>
    </div>
    <div class="card h-100" style="min-height: 500px;">
        <div class="card-body" style="overflow-y: auto; display: flex; flex-direction: column;" id="adminChatBox">
            <c:forEach var="m" items="${messages}">
                <div class="d-flex mb-3 w-100 ${m.adminReply ? 'justify-content-end' : 'justify-content-start'}">
                    <div class="${m.adminReply ? 'bg-primary text-white' : 'bg-light text-dark border'} p-3 rounded" style="max-width: 70%;">
                        ${m.message}
                        <div class="text-end mt-1" style="font-size: 0.7rem; opacity: 0.8;">
                            <fmt:formatDate value="${m.createdAt}" pattern="dd/MM HH:mm"/>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        <div class="card-footer">
            <form action="${pageContext.request.contextPath}/admin/tinnhan" method="POST">
                <input type="hidden" name="user_id" value="${chatUser.id}">
                <div class="input-group">
                    <input type="text" name="message" class="form-control" placeholder="Nhập tin nhắn trả lời..." required autofocus>
                    <button class="btn btn-primary"><i class="fas fa-paper-plane"></i> Gửi</button>
                </div>
            </form>
        </div>
    </div>
</div>
<script>
    var box = document.getElementById("adminChatBox");
    // Cuộn xuống cuối ngay khi vừa vào trang
    box.scrollTop = box.scrollHeight;

    function loadMessagesForAdmin() {
        var xhr = new XMLHttpRequest();
        // Gọi action mới get_messages_ajax với uid của khách hàng đang chat
        xhr.open("GET", "${pageContext.request.contextPath}/admin/tinnhan?action=get_messages_ajax&uid=${chatUser.id}", true);
        xhr.onload = function() {
            if (this.status === 200) {
                try {
                    var msgs = JSON.parse(this.responseText);
                    var html = "";
                    
                    msgs.forEach(function(m) {
                        // Admin Reply (bên phải) - Customer (bên trái)
                        var align = m.adminReply ? "justify-content-end" : "justify-content-start";
                        var bg = m.adminReply ? "bg-primary text-white" : "bg-light text-dark border";
                        
                        html += '<div class="d-flex mb-3 w-100 ' + align + '">';
                        html += '<div class="' + bg + ' p-3 rounded" style="max-width: 70%;">';
                        html += '<div>' + m.message + '</div>';
                        html += '<div class="text-end mt-1" style="font-size: 0.7rem; opacity: 0.8;">' + m.createdAt + '</div>';
                        html += '</div></div>';
                    });

                    // Kiểm tra xem Admin có đang cuộn lên xem tin cũ không
                    var isAtBottom = box.scrollHeight - box.clientHeight <= box.scrollTop + 100;
                    
                    box.innerHTML = html;

                    // Nếu đang ở dưới cùng thì mới tự cuộn theo tin mới
                    if (isAtBottom) {
                        box.scrollTop = box.scrollHeight;
                    }
                } catch (e) {
                    console.error("Lỗi xử lý tin nhắn Admin");
                }
            }
        };
        xhr.send();
    }

    // Tự động cập nhật mỗi 2 giây
    setInterval(loadMessagesForAdmin, 2000);
</script>