<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin - Users</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css"/>
</head>
<body>
<div class="admin-layout">

  <%@ include file="admin-sidebar.jsp" %>

  <main class="admin-main">
    <div class="admin-topbar">
      <h1>Users</h1>
    </div>

    <div class="admin-card">
      <h3 style="margin-bottom:16px;font-size:15px;font-weight:700">👥 All Users</h3>
      <table class="admin-table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="u" items="${users}">
            <tr>
              <td>#${u.id}</td>
              <td>${u.name}</td>
              <td>${u.email}</td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>

  </main>
</div>
</body>
</html>