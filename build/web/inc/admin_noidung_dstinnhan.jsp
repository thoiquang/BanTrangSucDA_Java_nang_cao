<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="container-fluid px-4">
    <h1 class="mt-4">Tin Nhắn Khách Hàng</h1>
    <div class="card mb-4">
        <div class="card-body">
            <div class="list-group">
                <c:forEach var="u" items="${listChatUsers}">
                    <a href="${pageContext.request.contextPath}/admin/tinnhan?action=detail&uid=${u.id}" class="list-group-item list-group-item-action d-flex justify-content-between align-items-center">
                        <div>
                            <div class="fw-bold fs-5">${u.fullName}</div>
                            <span class="text-muted small">${u.email}</span>
                        </div>
                        <span class="badge bg-primary rounded-pill">Xem <i class="fas fa-chevron-right ms-1"></i></span>
                    </a>
                </c:forEach>
                <c:if test="${empty listChatUsers}">
                    <div class="text-center py-5 text-muted">Chưa có tin nhắn nào.</div>
                </c:if>
            </div>
        </div>
    </div>
</div>