<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>JEFE-Shop - Cart</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/cart.css"/>
</head>
<body>

  <%@ include file="navbar.jsp" %>

  <div class="cart-page">

    <div class="cart-left">
      <h1 class="section-title">🛒 Your Cart
        <span class="cart-count-title">(${count} items)</span>
      </h1>

      <%-- Empty cart message --%>
      <c:if test="${empty cart}">
        <div class="cart-empty">
          <p>Your cart is empty.</p>
          <a href="${pageContext.request.contextPath}/home" class="btn-continue">
            ← Continue shopping
          </a>
        </div>
      </c:if>

      <%-- Cart items --%>
      <c:forEach var="item" items="${cart}">
        <div class="cart-item">

          <%-- Product image --%>
          <a href="${pageContext.request.contextPath}/product?id=${item.product.id}">
            <img src="${not empty item.product.image ? item.product.image : 'images/placeholder.png'}"
                 alt="${item.product.name}" class="cart-item-img"/>
          </a>

          <%-- Product info --%>
          <div class="cart-item-info">
            <a href="${pageContext.request.contextPath}/product?id=${item.product.id}"
               class="cart-item-name">${item.product.name}</a>
            <span class="cart-item-cat">${item.product.category}</span>
            <div class="cart-item-price">
              <fmt:formatNumber value="${item.product.price}" pattern="#,##0.00"/> €
            </div>
          </div>

          <%-- Quantity update form --%>
          <form action="${pageContext.request.contextPath}/cart" method="post" class="qty-form">
            <input type="hidden" name="action"    value="update"/>
            <input type="hidden" name="productId" value="${item.product.id}"/>
            <div class="qty-control">
              <button type="submit" name="quantity"
                      value="${item.quantity - 1}" class="qty-btn">−</button>
              <span class="qty-val">${item.quantity}</span>
              <button type="submit" name="quantity"
                      value="${item.quantity + 1}" class="qty-btn">+</button>
            </div>
          </form>

          <%-- Subtotal --%>
          <div class="cart-item-subtotal">
            <fmt:formatNumber value="${item.subtotal}" pattern="#,##0.00"/> €
          </div>

          <%-- Remove button --%>
          <form action="${pageContext.request.contextPath}/cart" method="post">
            <input type="hidden" name="action"    value="remove"/>
            <input type="hidden" name="productId" value="${item.product.id}"/>
            <button type="submit" class="btn-remove">✕</button>
          </form>

        </div>
      </c:forEach>

    </div>

    <%-- Order summary --%>
    <c:if test="${not empty cart}">
      <div class="cart-summary">
        <h3>Order Summary</h3>

        <c:forEach var="item" items="${cart}">
          <div class="summary-row">
            <span>${item.product.name} x${item.quantity}</span>
            <span><fmt:formatNumber value="${item.subtotal}" pattern="#,##0.00"/> €</span>
          </div>
        </c:forEach>

        <div class="summary-row">
          <span>Shipping</span>
          <span class="free">Free</span>
        </div>

        <div class="summary-row total">
          <span>Total</span>
          <span><fmt:formatNumber value="${total}" pattern="#,##0.00"/> €</span>
        </div>

        <%-- Checkout button --%>
        <c:choose>
          <c:when test="${not empty sessionScope.user}">
            <a href="${pageContext.request.contextPath}/order" class="btn-checkout">
              Checkout →
            </a>
          </c:when>
          <c:otherwise>
            <a href="${pageContext.request.contextPath}/login" class="btn-checkout">
              Login to checkout →
            </a>
          </c:otherwise>
        </c:choose>

        <a href="${pageContext.request.contextPath}/home" class="btn-continue">
          ← Continue shopping
        </a>

      </div>
    </c:if>

  </div>

  <%@ include file="footer.jsp" %>

</body>
</html>