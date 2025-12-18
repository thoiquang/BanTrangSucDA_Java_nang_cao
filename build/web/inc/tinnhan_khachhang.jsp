<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:import url="/inc/header.jsp" />
<c:import url="/inc/navbar.jsp" />

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow">
                <div class="card-header bg-primary text-white fw-bold d-flex justify-content-between align-items-center">
                    <span><i class="fas fa-user-tie me-2"></i>Hỗ trợ trực tuyến</span>
                    <a href="${pageContext.request.contextPath}/home" class="btn btn-sm btn-outline-light">Thoát</a>
                </div>
                <div class="card-body" id="chat-box" style="height: 450px; overflow-y: auto; background: #f8f9fa;">
                    <c:forEach var="m" items="${listMsg}">
                        <div class="d-flex mb-3 ${m.adminReply ? 'justify-content-start' : 'justify-content-end'}">
                            <div class="${m.adminReply ? 'bg-white text-dark border' : 'bg-primary text-white'} p-3 rounded shadow-sm" style="max-width: 75%;">
                                <div class="small fw-bold mb-1">${m.adminReply ? 'Nhân viên' : 'Bạn'}</div>
                                ${m.message}
                                <div class="text-end mt-1" style="font-size: 0.65rem; opacity: 0.7;">
                                    <fmt:formatDate value="${m.createdAt}" pattern="HH:mm"/>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
                <div class="card-footer bg-white">
                    <form id="chatForm" onsubmit="return sendMessage(event)">
                        <div class="input-group">
                            <input type="text" id="chatInput" name="message" class="form-control" placeholder="Nhập tin nhắn..." required autocomplete="off">
                            <button type="submit" class="btn btn-primary"><i class="fas fa-paper-plane"></i></button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    var chatBox = document.getElementById("chat-box");
    chatBox.scrollTop = chatBox.scrollHeight;

    function sendMessage(e) {
        e.preventDefault();
        var input = document.getElementById("chatInput");
        var msg = input.value.trim();
        if(!msg) return;

        var xhr = new XMLHttpRequest();
        xhr.open("POST", "${pageContext.request.contextPath}/tinnhan", true);
        xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
        xhr.onload = function() {
            if (this.status === 200) {
                input.value = "";
                loadMessages();
            }
        };
        xhr.send("message=" + encodeURIComponent(msg));
    }

    function loadMessages() {
        var xhr = new XMLHttpRequest();
        xhr.open("GET", "${pageContext.request.contextPath}/tinnhan?action=get_messages", true);
        xhr.onload = function() {
            if (this.status === 200) {
                var msgs = JSON.parse(this.responseText);
                var html = "";
                msgs.forEach(function(m) {
                    var align = m.isAdminReply ? "justify-content-start" : "justify-content-end";
                    var bg = m.isAdminReply ? "bg-white text-dark border" : "bg-primary text-white";
                    var name = m.isAdminReply ? "Nhân viên" : "Bạn";
                    
                    html += '<div class="d-flex mb-3 ' + align + '">';
                    html += '<div class="' + bg + ' p-3 rounded shadow-sm" style="max-width: 75%;">';
                    html += '<div class="small fw-bold mb-1">' + name + '</div>';
                    html += m.message;
                    html += '</div></div>';
                });
                chatBox.innerHTML = html;
            }
        };
        xhr.send();
    }
    // Auto refresh 2 giây
    setInterval(loadMessages, 2000);
</script>

<c:import url="/inc/footer.jsp" />