<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container my-5">
    <h2 class="text-center text-primary fw-bold mb-5">TIN TỨC & SỰ KIỆN</h2>
    <div class="row g-4">
        <c:forEach var="n" items="${listNews}">
            <div class="col-md-4">
                <div class="card h-100 shadow-sm border-0">
                    <a href="${pageContext.request.contextPath}/tintuc?id=${n.id}"><img src="${pageContext.request.contextPath}/assets/images/${n.image}" class="card-img-top" style="height: 200px; object-fit: cover;"></a>
                    <div class="card-body">
                        <small class="text-muted"><i class="far fa-calendar-alt"></i> <fmt:formatDate value="${n.createdDate}" pattern="dd/MM/yyyy"/></small>
                        <h5 class="card-title mt-2"><a href="${pageContext.request.contextPath}/tintuc?id=${n.id}" class="text-decoration-none text-dark">${n.title}</a></h5>
                        <p class="card-text text-muted text-truncate">${n.shortDescription}</p>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>