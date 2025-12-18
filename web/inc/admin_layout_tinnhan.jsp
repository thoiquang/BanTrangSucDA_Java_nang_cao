<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div id="layoutSidenav">
    <c:import url="/inc/admin_menu_trai.jsp" />
    <div id="layoutSidenav_content">
        <main>
            <c:choose>
                <c:when test="${isDetail == true}"><c:import url="/inc/admin_noidung_chitiettinnhan.jsp" /></c:when>
                <c:otherwise><c:import url="/inc/admin_noidung_dstinnhan.jsp" /></c:otherwise>
            </c:choose>
        </main>
        <footer class="py-4 bg-light mt-auto ps-4"><div class="text-muted small">Copyright &copy; Trang Sức HQ 2025</div></footer>
    </div>
</div>