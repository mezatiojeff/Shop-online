<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>JEFE-Shop - Login</title>
  <link rel="stylesheet" href="css/style.css"/>
  <link rel="stylesheet" href="css/login.css"/>
</head>
<body class="login-page">

  <%@ include file="navbar.jsp" %>

  <div class="login-container">

    <!-- Geometric background shapes -->
    <div class="shape s1"></div>
    <div class="shape s2"></div>
    <div class="shape s3"></div>
    <div class="shape s4"></div>
    <div class="shape s5"></div>
    <div class="shape s6"></div>
    <div class="shape s7"></div>

    <div class="login-card">

      <!-- Tabs: Login / Register -->
      <div class="login-tabs">
        <button class="login-tab ${empty param.mode || param.mode == 'login' ? 'active' : ''}"
                onclick="showLogin()">Login</button>
        <button class="login-tab ${param.mode == 'register' ? 'active' : ''}"
                onclick="showRegister()">Register</button>
      </div>

      <%-- Show error or success message if any --%>
      <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
      </c:if>
      <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
      </c:if>

      <!-- Login Form -->
      <div class="login-form" id="loginForm">
        <h2>Welcome back 👋</h2>
        <p>Login to your JEFE-Shop account</p>

        <form action="${pageContext.request.contextPath}/login" method="post">
          <div class="field">
            <label>Email</label>
            <input type="email" name="email" placeholder="you@example.com" required/>
          </div>
          <div class="field">
            <label>Password</label>
            <input type="password" name="password" placeholder="••••••••" required/>
          </div>
          <button type="submit" class="btn-submit">Login →</button>
        </form>

        <div class="footer-link">
          No account? <a href="#" onclick="showRegister()">Register</a>
        </div>
      </div>

      <!-- Register Form -->
      <div class="login-form" id="registerForm" style="display:none">
        <h2>Create account ✨</h2>
        <p>Join JEFE-Shop today</p>

        <form action="${pageContext.request.contextPath}/register" method="post">
          <div class="field">
            <label>Full name</label>
            <input type="text" name="name" placeholder="John Doe" required/>
          </div>
          <div class="field">
            <label>Email</label>
            <input type="email" name="email" placeholder="you@example.com" required/>
          </div>
          <div class="field">
            <label>Password</label>
            <input type="password" name="password" placeholder="••••••••" required/>
          </div>
          <button type="submit" class="btn-submit">Create account →</button>
        </form>

        <div class="footer-link">
          Already have an account? <a href="#" onclick="showLogin()">Login</a>
        </div>
      </div>

    </div>
  </div>

  <%@ include file="footer.jsp" %>

  <script>
    // Switch to login form
    function showLogin() {
      document.getElementById('loginForm').style.display = 'block';
      document.getElementById('registerForm').style.display = 'none';
      document.querySelectorAll('.login-tab')[0].classList.add('active');
      document.querySelectorAll('.login-tab')[1].classList.remove('active');
    }

    // Switch to register form
    function showRegister() {
      document.getElementById('loginForm').style.display = 'none';
      document.getElementById('registerForm').style.display = 'block';
      document.querySelectorAll('.login-tab')[0].classList.remove('active');
      document.querySelectorAll('.login-tab')[1].classList.add('active');
    }

    // Auto-show register form if mode=register in URL
    window.onload = function() {
      const params = new URLSearchParams(window.location.search);
      if (params.get('mode') === 'register') showRegister();
    }
  </script>

</body>
</html>