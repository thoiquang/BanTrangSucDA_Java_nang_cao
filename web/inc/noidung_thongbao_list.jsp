<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:forEach var="n" items="${listNotif}">
    <li><a class="dropdown-item small border-bottom py-2" href="#">
        <div class="text-wrap">${n.content}</div>
        <small class="text-muted">vừa xong</small>
    </a></li>
</c:forEach>
<c:if test="${empty listNotif}">
    <li class="text-center py-3 text-muted">Không có thông báo nào</li>
</c:if>