<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8" />
            <meta name="viewport" content="width=device-width,initial-scale=1.0" />
            <title>Thanh toán – TechZone</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=2" />
        </head>

        <body>
            <%@ include file="header.jsp" %>

                <section class="section">
                    <h1 class="section-title" style="margin-bottom:2rem">💳 Thanh toán</h1>

                    <c:if test="${not empty error}">
                        <div
                            style="background:rgba(255,107,107,.1);border:1px solid rgba(255,107,107,.3);border-radius:var(--radius-sm);padding:12px 16px;color:#ff6b6b;margin-bottom:1.5rem">
                            ❌ ${error}</div>
                    </c:if>

                    <div class="checkout-grid">
                        
                        <div>
                            <div class="glass-card" style="margin-bottom:1.5rem">
                                <h3 style="font-size:1.1rem;font-weight:700;margin-bottom:1.5rem">📦 Thông tin giao hàng
                                </h3>
                                <form method="post" action="${pageContext.request.contextPath}/checkout"
                                    id="checkoutForm">
                                    <div class="form-group">
                                        <label class="form-label">Họ và tên người nhận *</label>
                                        <input class="form-control" type="text" name="fullName"
                                            placeholder="Nguyễn Văn A" value="${currentUser.name}" required />
                                    </div>
                                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem">
                                        <div class="form-group">
                                            <label class="form-label">Số điện thoại *</label>
                                            <input class="form-control" type="tel" name="phone" placeholder="0901234567"
                                                value="${currentUser.phone}" required />
                                        </div>
                                        <div class="form-group">
                                            <label class="form-label">Phương thức thanh toán</label>
                                            <select class="form-control" name="payment">
                                                <option value="cod">💵 Thanh toán khi nhận hàng (COD)</option>
                                                <option value="bank">🏦 Chuyển khoản ngân hàng</option>
                                                <option value="momo">💜 Ví Momo</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label class="form-label">Địa chỉ giao hàng *</label>
                                        <input class="form-control" type="text" name="address"
                                            placeholder="Số nhà, đường, phường/xã, quận/huyện, tỉnh/thành"
                                            value="${currentUser.address}" required />
                                    </div>
                                    <div class="form-group">
                                        <label class="form-label">Ghi chú đơn hàng</label>
                                        <textarea class="form-control" name="note" rows="3"
                                            placeholder="Ghi chú thêm, ví dụ: giao giờ hành chính..."></textarea>
                                    </div>
                                    <button type="submit" class="btn btn-primary btn-lg"
                                        style="width:100%;justify-content:center">
                                        🎉 Đặt hàng ngay
                                    </button>
                                </form>
                            </div>
                        </div>

                        
                        <div class="order-summary">
                            <div class="order-summary-title">📋 Đơn hàng của bạn</div>
                            <c:forEach var="item" items="${cart}">
                                <c:if test="${not empty item.product}">
                                    <div
                                        style="display:flex;gap:10px;align-items:center;padding:8px 0;border-bottom:1px solid var(--border)">
                                        <div style="width:40px;height:40px;display:flex;align-items:center;justify-content:center;flex-shrink:0">
                                            <c:choose>
                                                <c:when test="${not empty item.product.imageUrl}">
                                                    <img src="${pageContext.request.contextPath}/${item.product.imageUrl}" alt="${item.product.name}" 
                                                         style="width:100%;height:100%;object-fit:contain;border-radius:4px;" />
                                                </c:when>
                                                <c:otherwise>
                                                    <div style="font-size:1.8rem">${item.product.emoji}</div>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div style="flex:1">
                                            <div style="font-size:.85rem;font-weight:600">${item.product.name}</div>
                                            <div style="font-size:.78rem;color:var(--text-secondary)">SL:
                                                ${item.quantity}</div>
                                        </div>
                                        <div style="font-size:.9rem;font-weight:600;color:var(--primary)">
                                            ${item.formattedSubtotal}</div>
                                    </div>
                                </c:if>
                            </c:forEach>
                            <div class="summary-item" style="margin-top:8px">
                                <span>Phí vận chuyển</span><span style="color:#00b894">Miễn phí</span>
                            </div>
                            <div style="margin-top:1rem;border-top:1px dashed var(--border);padding-top:1rem;">
                                <form action="${pageContext.request.contextPath}/checkout/apply-discount" method="post" style="display:flex;gap:8px;">
                                    <input type="text" name="code" class="form-control" placeholder="Nhập mã giảm giá..." style="flex:1;padding:8px 12px;font-size:.85rem;" value="${appliedDiscount != null ? appliedDiscount.code : ''}" />
                                    <button type="submit" class="btn btn-primary" style="padding:8px 16px;font-size:.85rem;">Áp dụng</button>
                                </form>
                                <c:if test="${not empty discountError}">
                                    <div style="color:#ff6b6b;font-size:.8rem;margin-top:8px;font-weight:600;">❌ ${discountError}</div>
                                </c:if>
                                <c:if test="${not empty appliedDiscount}">
                                    <div style="color:#10B981;font-size:.8rem;margin-top:8px;font-weight:600;display:flex;justify-content:space-between;">
                                        <span>✔️ Đã áp dụng mã ${appliedDiscount.code}</span>
                                        <form action="${pageContext.request.contextPath}/checkout/apply-discount" method="post" style="display:inline;">
                                            <input type="hidden" name="code" value="" />
                                            <button type="submit" style="background:none;border:none;color:#ff6b6b;cursor:pointer;font-size:.8rem;padding:0;font-weight:700;">Gỡ bỏ</button>
                                        </form>
                                    </div>
                                </c:if>
                            </div>

                            <% 
                                long total = (Long) request.getAttribute("total");
                                long finalTotal = (Long) request.getAttribute("finalTotal");
                                Long discountAmountObj = (Long) request.getAttribute("discountAmount");
                                long discountAmount = discountAmountObj != null ? discountAmountObj : 0L;
                                
                                String formattedTotal = String.format("%,d", total).replace(",", ".") + "đ";
                                String formattedFinal = String.format("%,d", finalTotal).replace(",", ".") + "đ";
                                String formattedDiscount = "-" + String.format("%,d", discountAmount).replace(",", ".") + "đ";
                                
                                pageContext.setAttribute("formattedTotal", formattedTotal);
                                pageContext.setAttribute("formattedFinal", formattedFinal);
                                pageContext.setAttribute("formattedDiscount", formattedDiscount);
                            %>
                            
                            <c:if test="${not empty appliedDiscount}">
                                <div class="summary-item" style="margin-top:12px;color:var(--text-secondary);">
                                    <span>Tạm tính</span><span>${formattedTotal}</span>
                                </div>
                                <div class="summary-item" style="margin-top:4px;color:#10B981;font-weight:600;">
                                    <span>Giảm giá</span><span>${formattedDiscount}</span>
                                </div>
                            </c:if>
                            
                            <div class="summary-total">
                                <span>Tổng thanh toán</span>
                                <span>${formattedFinal}</span>
                            </div>
                                <div
                                    style="background:rgba(108,99,255,.1);border:1px solid rgba(108,99,255,.2);border-radius:var(--radius-sm);padding:12px;margin-top:1rem;font-size:.82rem;color:var(--text-secondary)">
                                    🛡️ Đơn hàng được bảo vệ bởi chính sách đổi trả 30 ngày
                                </div>
                        </div>
                    </div>
                </section>

                <%@ include file="footer.jsp" %>
        </body>

        </html>