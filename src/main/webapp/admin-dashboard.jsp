<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin - Dashboard</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
</head>
<body>
<div class="admin-layout">

  <%@ include file="admin-sidebar.jsp" %>

  <main class="admin-main">
    <div class="admin-topbar">
      <h1>Dashboard</h1>
      <span>Welcome, ${sessionScope.admin.username} 👋</span>
    </div>

    <%-- Stats cards --%>
    <div class="admin-stats">
      <div class="stat-card">
        <div class="stat-icon">📦</div>
        <div class="stat-value">${countProducts}</div>
        <div class="stat-label">Total Products</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon">🛒</div>
        <div class="stat-value">${countOrders}</div>
        <div class="stat-label">Total Orders</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon">👥</div>
        <div class="stat-value">${countUsers}</div>
        <div class="stat-label">Total Users</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon">💰</div>
        <div class="stat-value">
          <fmt:formatNumber value="${totalRevenue}" pattern="#,##0.00"/> €
        </div>
        <div class="stat-label">Total Revenue</div>
      </div>
    </div>

    <%-- Quick links --%>
    <div class="admin-quick">
      <a href="${pageContext.request.contextPath}/admin?page=products" class="quick-btn">
        📦 Manage Products
      </a>
      <a href="${pageContext.request.contextPath}/admin?page=users" class="quick-btn">
        👥 Manage Users
      </a>
    </div>

  </main>
</div>
</body>
</html>