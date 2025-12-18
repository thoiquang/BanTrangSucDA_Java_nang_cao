<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container-fluid px-4">
    <h1 class="mt-4">Quản Lý Đơn Hàng</h1>
    <div class="card mb-4">
        <div class="card-body">
            <table class="table table-striped table-hover align-middle">
                <thead class="table-dark"><tr><th>ID</th><th>Khách hàng</th><th>Ngày đặt</th><th>Tổng tiền</th><th>Trạng thái</th><th>Hành động</th></tr></thead>
                <tbody>
                    <c:forEach var="o" items="${listOrder}">
                        <tr>
                            <td>#${o.id}</td>
                            <td>${o.fullName}<br><small class="text-muted">${o.phone}</small></td>
                            <td>${o.createdAt}</td>
                            <td class="text-danger fw-bold"><fmt:formatNumber value="${o.totalMoney}" type="currency" currencyCode="VND" maxFractionDigits="0"/></td>
                            <td><span class="badge bg-secondary">${o.status}</span></td>
                            <td><a href="donhang?action=detail&id=${o.id}" class="btn btn-primary btn-sm">Chi tiết</a></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>