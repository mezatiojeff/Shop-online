<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<aside class="admin-sidebar">
  <div class="sidebar-logo">
    <i class="fas fa-store"></i> Admin Panel
  </div>

  <nav class="sidebar-nav">
    <a href="${pageContext.request.contextPath}/admin"
       class="sidebar-item ${empty param.page ? 'active' : ''}">
      <i class="fas fa-chart-bar"></i> Dashboard
    </a>
    <a href="${pageContext.request.contextPath}/admin?page=products"
       class="sidebar-item ${param.page == 'products' ? 'active' : ''}">
      <i class="fas fa-box"></i> Products
    </a>
    <a href="${pageContext.request.contextPath}/admin?page=users"
       class="sidebar-item ${param.page == 'users' ? 'active' : ''}">
      <i class="fas fa-users"></i> Users
    </a>
    <a href="${pageContext.request.contextPath}/home"
       class="sidebar-item">
      <i class="fas fa-home"></i> Back to Shop
    </a>
  </nav>

  <form action="${pageContext.request.contextPath}/admin" method="post" class="sidebar-logout">
    <input type="hidden" name="action" value="logout"/>
    <button type="submit" class="sidebar-item logout-btn">
      <i class="fas fa-sign-out-alt"></i> Logout
    </button>
  </form>
</aside>