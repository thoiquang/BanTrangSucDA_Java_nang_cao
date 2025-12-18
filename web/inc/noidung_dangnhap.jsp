<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card shadow border-0">
                <div class="card-body p-4">
                    <ul class="nav nav-pills nav-fill mb-4">
                        <li class="nav-item"><a class="nav-link ${activeTab == 'register' ? '' : 'active'} fw-bold" href="#login" data-bs-toggle="pill">Đăng Nhập</a></li>
                        <li class="nav-item"><a class="nav-link ${activeTab == 'register' ? 'active' : ''} fw-bold" href="#register" data-bs-toggle="pill">Đăng Ký</a></li>
                    </ul>
                    <div class="tab-content">
                        <div class="tab-pane fade ${activeTab == 'register' ? '' : 'show active'}" id="login">
                            <form action="dangnhap" method="POST">
                                <input type="hidden" name="action" value="login">
                                <div class="mb-3"><input type="email" class="form-control" name="email" placeholder="Email" required></div>
                                <div class="mb-3"><input type="password" class="form-control" name="password" placeholder="Mật khẩu" required></div>
                                <button class="btn btn-primary w-100">Đăng Nhập</button>
                            </form>
                        </div>
                        <div class="tab-pane fade ${activeTab == 'register' ? 'show active' : ''}" id="register">
                            <form action="dangky" method="POST">
                                <input type="hidden" name="action" value="register">
                                <div class="mb-3"><input type="text" class="form-control" name="fullname" placeholder="Họ và tên" required></div>
                                <div class="mb-3"><input type="email" class="form-control" name="email" placeholder="Email" required></div>
                                <div class="mb-3"><input type="text" class="form-control" name="phone" placeholder="Số điện thoại" required></div>
                                <div class="mb-3"><input type="text" class="form-control" name="address" placeholder="Địa chỉ" required></div>
                                <div class="mb-3"><input type="password" class="form-control" name="password" placeholder="Mật khẩu" required></div>
                                <div class="mb-3"><input type="password" class="form-control" name="re-password" placeholder="Nhập lại mật khẩu" required></div>
                                <button class="btn btn-success w-100">Đăng Ký</button>
                            </form>
                        </div>
                    </div>
                    <c:if test="${not empty error}"><div class="alert alert-danger mt-3 text-center small">${error}</div></c:if>
                    <c:if test="${not empty success}"><div class="alert alert-success mt-3 text-center small">${success}</div></c:if>
                </div>
            </div>
        </div>
    </div>
</div>