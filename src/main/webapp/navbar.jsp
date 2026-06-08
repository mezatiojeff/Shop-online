<%-- navbar.jsp : Reusable navigation bar included in all pages --%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<nav class="navbar">

  <%-- Logo / Home link --%>
  <a href="${pageContext.request.contextPath}/home" class="logo">JEFE-Shop</a>

  <form class="search-form" action="${pageContext.request.contextPath}/home" method="get">

  <%-- Search bar: submits to HomeServlet with ?search= --%>
  <form class="search-form" action="${pageContext.request.contextPath}/" method="get">
    <input type="text"
           name="search"
           placeholder="Search for a product..."
           value="${activeSearch}"/>
    <button type="submit">Search</button>
  </form>

  <%-- Right side: login link + cart icon --%>
  <div class="nav-right">

    <%-- Show username if logged in, otherwise show Login link --%>
    <c:choose>
      <c:when test="${not empty sessionScope.user}">
        <span>Hello, ${sessionScope.user.name}</span>
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
      </c:when>
      <c:otherwise>
        <a href="${pageContext.request.contextPath}/login">Login</a>
      </c:otherwise>
    </c:choose>

    <%-- Cart icon with item count from session --%>
    <a href="${pageContext.request.contextPath}/cart" class="cart-link">
      Cart
      <c:if test="${not empty sessionScope.cartCount}">
        <span class="cart-badge">${sessionScope.cartCount}</span>
      </c:if>
    </a>

    <c:if test="${not empty sessionScope.user}">
      <a href="${pageContext.request.contextPath}/wishlist">❤ Wishlist</a>
    </c:if>

  </div>
</nav>