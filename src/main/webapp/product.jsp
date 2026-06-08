<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>JEFE-Shop - ${product.name}</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/product.css"/>
</head>
<body>

  <%@ include file="navbar.jsp" %>

  <%-- Breadcrumb navigation --%>
  <div class="breadcrumb">
    <a href="${pageContext.request.contextPath}/home">Home</a>
    <span>›</span>
    <a href="${pageContext.request.contextPath}/home?category=${product.category}">${product.category}</a>
    <span>›</span>
    ${product.name}
  </div>

  <div class="product-page">

    <%-- Product image --%>
    <div class="product-img-box">
      <img src="${not empty product.image ? product.image : 'images/placeholder.png'}"
           alt="${product.name}" class="product-main-img"/>
    </div>

    <%-- Product details --%>
    <div class="product-details">

      <%-- Category badge --%>
      <span class="product-cat-badge">${product.category}</span>

      <%-- Product name --%>
      <h1 class="product-title">${product.name}</h1>

      <%-- Price --%>
      <div class="product-price-big">${product.price} €</div>

      <%-- Stock status --%>
      <div class="product-stock">
        <c:choose>
          <c:when test="${product.stock > 0}">
            <span class="stock-dot in-stock"></span>
            ${product.stock} items in stock
          </c:when>
          <c:otherwise>
            <span class="stock-dot out-of-stock"></span>
            Out of stock
          </c:otherwise>
        </c:choose>
      </div>

      <%-- Description --%>
      <p class="product-desc">${product.description}</p>

      <%-- Add to cart form --%>
      <c:choose>
        <c:when test="${product.stock > 0}">
          <form action="${pageContext.request.contextPath}/cart" method="post">
            <input type="hidden" name="productId" value="${product.id}"/>

            <%-- Quantity selector --%>
            <div class="qty-row">
              <span class="qty-label">Quantity</span>
              <div class="qty-control">
                <button type="button" class="qty-btn"
                        onclick="decreaseQty()">−</button>
                <input class="qty-input" type="number"
                       id="quantity" name="quantity"
                       value="1" min="1" max="${product.stock}"/>
                <button type="button" class="qty-btn"
                        onclick="increaseQty()">+</button>
              </div>
            </div>

            <%-- Action buttons --%>
            <div class="action-row">

              <%-- Add to cart form --%>
              <form action="${pageContext.request.contextPath}/cart" method="post" style="flex:1">
                <input type="hidden" name="productId" value="${product.id}"/>
                <input type="hidden" name="quantity"  value="1"/>
                <button type="submit" class="btn-add-big">🛒 Add to cart</button>
              </form>

              <%-- Wishlist form - completely separate --%>
              <c:choose>
                <c:when test="${not empty sessionScope.user}">
                  <form action="${pageContext.request.contextPath}/wishlist" method="post">
                    <input type="hidden" name="productId" value="${product.id}"/>
                    <button type="submit" class="btn-wishlist ${inWishlist ? 'wishlisted' : ''}">
                      ${inWishlist ? '❤' : '♡'}
                    </button>
                  </form>
                </c:when>
                <c:otherwise>
                  <a href="${pageContext.request.contextPath}/login"
                     class="btn-wishlist" title="Login to save">♡</a>
                </c:otherwise>
              </c:choose>

            </div>

          </form>
        </c:when>
        <c:otherwise>
          <button class="btn-add-big btn-disabled" disabled>Out of stock</button>
        </c:otherwise>
      </c:choose>

    </div>
  </div>

  <%@ include file="footer.jsp" %>

  <script>
    // Increase quantity
    function increaseQty() {
      const input = document.getElementById('quantity');
      const max   = parseInt(input.getAttribute('max'));
      if (parseInt(input.value) < max) {
        input.value = parseInt(input.value) + 1;
      }
    }

    // Decrease quantity
    function decreaseQty() {
      const input = document.getElementById('quantity');
      if (parseInt(input.value) > 1) {
        input.value = parseInt(input.value) - 1;
      }
    }
  </script>

</body>
</html>