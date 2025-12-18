<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container-fluid px-4">
    <h1 class="mt-4">Bảng Điều Khiển</h1>
    <ol class="breadcrumb mb-4"><li class="breadcrumb-item active">Tổng quan hệ thống</li></ol>
    
    <div class="row">
        <div class="col-xl-3 col-md-6">
            <div class="card bg-primary text-white mb-4">
                <div class="card-body fw-bold">DOANH THU</div>
                <div class="card-footer d-flex align-items-center justify-content-between">
                    <span class="h5 mb-0"><fmt:formatNumber value="${totalRevenue}" type="currency" currencyCode="VND" maxFractionDigits="0"/></span>
                    <i class="fas fa-dollar-sign fa-2x text-white-50"></i>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="card bg-warning text-white mb-4">
                <div class="card-body fw-bold">ĐƠN HÀNG</div>
                <div class="card-footer d-flex align-items-center justify-content-between">
                    <span class="h5 mb-0">${cntOrder}</span>
                    <i class="fas fa-shopping-cart fa-2x text-white-50"></i>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="card bg-success text-white mb-4">
                <div class="card-body fw-bold">SẢN PHẨM</div>
                <div class="card-footer d-flex align-items-center justify-content-between">
                    <span class="h5 mb-0">${cntProduct}</span>
                    <i class="fas fa-box fa-2x text-white-50"></i>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="card bg-danger text-white mb-4">
                <div class="card-body fw-bold">KHÁCH HÀNG</div>
                <div class="card-footer d-flex align-items-center justify-content-between">
                    <span class="h5 mb-0">${cntUser}</span>
                    <i class="fas fa-users fa-2x text-white-50"></i>
                </div>
            </div>
        </div>
    </div>

    <div class="card mb-4">
        <div class="card-header fw-bold">
            <i class="fas fa-table me-1"></i>
            Đơn Hàng Vừa Đặt (Mới nhất)
        </div>
        <div class="card-body">
            <table class="table table-striped table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Mã đơn</th>
                        <th>Khách hàng</th>
                        <th>Thời gian</th>
                        <th class="text-end">Tổng tiền</th>
                        <th class="text-center">Trạng thái</th>
                        <th class="text-center">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="o" items="${recentOrders}">
                        <tr>
                            <td>#${o.id}</td>
                            <td>${o.fullName}</td>
                            <td><fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm:ss"/></td>
                            <td class="text-end fw-bold text-danger">
                                <fmt:formatNumber value="${o.totalMoney}" type="currency" currencyCode="VND" maxFractionDigits="0"/>
                            </td>
                            <td class="text-center">
                                <span class="badge ${o.status == 'Đang xử lý' ? 'bg-warning text-dark' : (o.status == 'Đã giao' ? 'bg-success' : 'bg-secondary')}">
                                    ${o.status}
                                </span>
                            </td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/admin/donhang?action=detail&id=${o.id}" class="btn btn-primary btn-sm">
                                    <i class="fas fa-eye"></i> Xem
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <c:if test="${empty recentOrders}">
                        <tr>
                            <td colspan="6" class="text-center text-muted">Chưa có đơn hàng nào.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>