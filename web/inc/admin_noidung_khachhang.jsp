<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container-fluid px-4">
    <h1 class="mt-4">Quản Lý Khách Hàng</h1>
    <div class="card mb-4">
        <div class="card-body">
            <table class="table table-hover">
                <thead><tr><th>ID</th><th>Họ tên</th><th>Email</th><th>Vai trò</th><th>Hành động</th></tr></thead>
                <tbody>
                    <c:forEach var="u" items="${listUser}">
                        <tr>
                            <td>#${u.id}</td>
                            <td>${u.fullName}</td>
                            <td>${u.email}</td>
                            <td><span class="badge ${u.role == 'admin' ? 'bg-danger' : 'bg-primary'}">${u.role}</span></td>
                            <td>
                                <c:if test="${sessionScope.user.id != u.id}">
                                    <a href="${pageContext.request.contextPath}/admin/khachhang?action=delete&id=${u.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Xóa khách hàng này?')">Xóa</a>
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>