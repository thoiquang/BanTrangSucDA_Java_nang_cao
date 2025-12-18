<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container-fluid px-4">
    <div class="d-flex justify-content-between align-items-center mt-4 mb-4">
        <h1 class="h3">${product != null ? 'Cập Nhật Sản Phẩm' : 'Thêm Sản Phẩm Mới'}</h1>
        <a href="${pageContext.request.contextPath}/admin/sanpham" class="btn btn-secondary">Quay lại</a>
    </div>

    <div class="card mb-4">
        <div class="card-body">
            <form action="${pageContext.request.contextPath}/admin/sanpham" method="POST" enctype="multipart/form-data">
                <input type="hidden" name="action" value="${product != null ? 'update' : 'insert'}">
                <c:if test="${product != null}">
                    <input type="hidden" name="id" value="${product.id}">
                    <input type="hidden" name="old_image" value="${product.image}">
                </c:if>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Tên sản phẩm</label>
                        <input type="text" class="form-control" name="name" value="${product.name}" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-bold">Danh mục</label>
                        <select class="form-select" name="category_id">
                            <c:forEach var="c" items="${listCategory}">
                                <option value="${c.id}" ${product.categoryId == c.id ? 'selected' : ''}>${c.name}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <div class="row mb-3">
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Giá gốc</label>
                        <input type="number" class="form-control" name="price" value="${product != null ? product.price : 0}" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Giá KM (Tùy chọn)</label>
                        <input type="number" class="form-control" name="promotion_price" value="${product != null ? product.promotionPrice : 0}">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Số lượng</label>
                        <input type="number" class="form-control" name="quantity" value="${product != null ? product.quantity : 10}">
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Hình ảnh</label>
                    <input type="file" class="form-control" name="image">
                    <c:if test="${product.image != null}">
                        <div class="mt-2 small text-muted">Hiện tại: ${product.image}</div>
                    </c:if>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold">Mô tả ngắn</label>
                    <textarea class="form-control" name="short_description" rows="2">${product.shortDescription}</textarea>
                </div>
                <div class="mb-3">
                    <label class="form-label fw-bold">Mô tả chi tiết</label>
                    <textarea class="form-control" name="long_description" rows="4">${product.longDescription}</textarea>
                </div>

                <div class="form-check mb-3">
                    <input class="form-check-input" type="checkbox" name="is_featured" value="true" ${product.featured ? 'checked' : ''}>
                    <label class="form-check-label">Sản phẩm nổi bật</label>
                </div>

                <button type="submit" class="btn btn-primary px-4">Lưu Dữ Liệu</button>
            </form>
        </div>
    </div>
</div>