<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Login</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
</head>
<body class="login-page">

  <div class="login-container">
    <div class="shape s1"></div>
    <div class="shape s2"></div>
    <div class="shape s3"></div>
    <div class="shape s4"></div>

    <div class="login-card">
      <div style="padding:24px 32px 0;text-align:center">
        <div style="font-size:36px">⚙️</div>
        <h2 style="font-size:22px;font-weight:700;color:#1a1a2e;margin:8px 0 4px">Admin Panel</h2>
        <p style="font-size:13px;color:#999;margin-bottom:20px">Sign in to manage your store</p>
      </div>

      <c:if test="${not empty error}">
        <div class="alert alert-error" style="margin:0 32px 16px">${error}</div>
      </c:if>

      <div class="login-form">
        <form action="${pageContext.request.contextPath}/admin" method="post">
          <input type="hidden" name="action" value="login"/>
          <div class="field">
            <label>Username</label>
            <input type="text" name="username" placeholder="admin" required/>
          </div>
          <div class="field">
            <label>Password</label>
            <input type="password" name="password" placeholder="••••••••" required/>
          </div>
          <button type="submit" class="btn-submit">Login →</button>
        </form>
        <div class="footer-link" style="margin-top:16px">
          <a href="${pageContext.request.contextPath}/home">← Back to shop</a>
        </div>
      </div>
    </div>
  </div>

</body>
</html>