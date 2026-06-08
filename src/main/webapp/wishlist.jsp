<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>JEFE-Shop - Wishlist</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
</head>
<body>

  <%@ include file="navbar.jsp" %>

  <main style="max-width:1100px;margin:0 auto;padding:40px">

    <%-- Header row: title + back button --%>
    <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:32px">
      <h1 style="font-size:24px;font-weight:700;color:#1a1a2e">❤ My Wishlist</h1>
      <a href="${pageContext.request.contextPath}/home"
         style="display:inline-flex;align-items:center;gap:8px;
                padding:10px 22px;
                background:linear-gradient(135deg,#1A1AFF,#7B2FFF);
                color:#fff;border-radius:50px;font-size:14px;
                font-weight:600;text-decoration:none;
                box-shadow:0 4px 16px rgba(90,26,255,0.25)">
        🏠 Back to Shop
      </a>
    </div>

    <%-- Empty wishlist --%>
    <c:if test="${empty wishlist}">
      <div style="text-align:center;padding:60px;color:#aaa;font-size:15px;
                  background:#fff;border-radius:20px">
        <p style="font-size:40px;margin-bottom:16px">♡</p>
        <p style="margin-bottom:16px">Your wishlist is empty.</p>
        <a href="${pageContext.request.contextPath}/home"
           style="color:#7B2FFF;font-weight:600">Browse products →</a>
      </div>
    </c:if>

    <%-- Product grid --%>
    <section class="product-grid">
      <c:forEach var="p" items="${wishlist}">
        <div class="product-card">
          <a href="${pageContext.request.contextPath}/product?id=${p.id}">
            <div class="product-img-wrapper">
              <img src="${not empty p.image ? p.image : 'images/placeholder.png'}"
                   alt="${p.name}" class="product-img"/>
            </div>
          </a>
          <div class="product-info">
            <h2 class="product-name">
              <a href="${pageContext.request.contextPath}/product?id=${p.id}">${p.name}</a>
            </h2>
            <span class="product-category">${p.category}</span>
            <div class="product-footer">
              <span class="product-price">${p.price} €</span>
              <div style="display:flex;gap:8px">
                <form action="${pageContext.request.contextPath}/cart" method="post">
                  <input type="hidden" name="productId" value="${p.id}"/>
                  <input type="hidden" name="quantity"  value="1"/>
                  <button type="submit" class="btn-add">+ Add</button>
                </form>
                <form action="${pageContext.request.contextPath}/wishlist" method="post">
                  <input type="hidden" name="productId" value="${p.id}"/>
                  <input type="hidden" name="action"    value="remove"/>
                  <button type="submit" class="btn-add"
                          style="background:#fde8e8;color:#ef4444;border:none">✕</button>
                </form>
              </div>
            </div>
          </div>
        </div>
      </c:forEach>
    </section>

  </main>

  <%@ include file="footer.jsp" %>

</body>
</html>