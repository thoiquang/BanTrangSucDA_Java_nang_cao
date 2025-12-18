<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container my-5">
    <div class="row">
        <div class="col-lg-3 mb-4">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-primary text-white fw-bold">
                    <i class="fas fa-user-circle me-2"></i>TÀI KHOẢN
                </div>
                <div class="list-group list-group-flush">
                    <a href="${pageContext.request.contextPath}/taikhoan?action=profile" class="list-group-item list-group-item-action ${isProfile ? 'active' : ''}">
                       <i class="fas fa-id-card me-2"></i>Hồ sơ của tôi
                    </a>
                    
                    <a href="${pageContext.request.contextPath}/taikhoan?action=naptien" class="list-group-item list-group-item-action ${page == 'naptien' ? 'active' : ''}">
                       <i class="fas fa-wallet me-2"></i>Nạp tiền vào ví
                    </a>
                    
                    <a href="${pageContext.request.contextPath}/taikhoan?action=donhang" class="list-group-item list-group-item-action ${!isProfile && page != 'naptien' ? 'active' : ''}">
                       <i class="fas fa-shopping-bag me-2"></i>Đơn mua
                    </a>
                    <a href="${pageContext.request.contextPath}/dangxuat" class="list-group-item list-group-item-action text-danger fw-bold">
                       <i class="fas fa-sign-out-alt me-2"></i>Đăng xuất
                    </a>
                </div>
            </div>
        </div>

        <div class="col-lg-9">
            <c:if test="${not empty success}">
                <div class="alert alert-success alert-dismissible fade show">
                    <i class="fas fa-check-circle me-2"></i>${success}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
             <c:if test="${not empty error}">
                <div class="alert alert-danger alert-dismissible fade show">
                    <i class="fas fa-exclamation-circle me-2"></i>${error}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <c:choose>
                <c:when test="${isProfile}">
                    <c:import url="/inc/taikhoan_thongtin.jsp" />
                </c:when>
                
                <c:when test="${page == 'naptien'}">
                    <c:import url="/inc/taikhoan_naptien.jsp" />
                </c:when>
                
                <c:otherwise>
                    <c:import url="/inc/taikhoan_donhang.jsp" />
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>