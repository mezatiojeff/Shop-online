<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>JEFE-Shop</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
</head>

<body>

  <%@ include file="navbar.jsp" %>

  <main>

    <%-- Hero section with image slider --%>
    <section class="hero">
      <div class="hero-slides">
        <div class="hero-slide active" style="background-image:url('/ECommerce/images/hero-bg.jpg')"></div>
        <div class="hero-slide" style="background-image:url('/ECommerce/images/hero-bg2.jpg')"></div>
        <div class="hero-slide" style="background-image:url('/ECommerce/images/hero-bg3.jpg')"></div>
        <div class="hero-slide" style="background-image:url('/ECommerce/images/hero-bg4.jpg')"></div>
        <div class="hero-slide" style="background-image:url('/ECommerce/images/hero-bg5.jpg')"></div>
      </div>
      <div class="hero-overlay"></div>
      <div class="hero-content">
        <h1>Welcome to JEFE-Shop</h1>
        <p>Thousands of products at the best price.</p>
        <a href="#products" class="hero-btn">Shop now →</a>
      </div>
      <!-- Dots navigation -->
      <div class="hero-dots">
        <span class="dot active" onclick="goToSlide(0)"></span>
        <span class="dot" onclick="goToSlide(1)"></span>
        <span class="dot" onclick="goToSlide(2)"></span>
        <span class="dot" onclick="goToSlide(3)"></span>
        <span class="dot" onclick="goToSlide(4)"></span>
      </div>
    </section>

    <section class="categories">
      <a href="${pageContext.request.contextPath}/home"
         class="pill ${empty activeCategory ? 'active' : ''}">All</a>
      <a href="${pageContext.request.contextPath}/home?category=Electronics"
         class="pill ${activeCategory == 'Electronics' ? 'active' : ''}">Electronics</a>
      <a href="${pageContext.request.contextPath}/home?category=Clothing"
         class="pill ${activeCategory == 'Clothing' ? 'active' : ''}">Clothing</a>
      <a href="${pageContext.request.contextPath}/home?category=Home"
         class="pill ${activeCategory == 'Home' ? 'active' : ''}">Home</a>
      <a href="${pageContext.request.contextPath}/home?category=Sport"
         class="pill ${activeCategory == 'Sport' ? 'active' : ''}">Sport</a>
    </section>



    <h2 class="section-title">Our products</h2>

    <section class="product-grid">

     <section class="product-grid" id="products">

      <c:if test="${empty products}">
        <p class="no-results">No products found.</p>
      </c:if>

      <c:forEach var="p" items="${products}">
        <div class="product-card">
          <a href="${pageContext.request.contextPath}/product?id=${p.id}">
            <div class="product-img-wrapper">
              <img src="${not empty p.image ? p.image : 'images/placeholder.png'}"
                   alt="${p.name}" class="product-img"/>
              <span class="product-badge">NEW</span>
            </div>
          </a>
          <div class="product-info">
            <h2 class="product-name">
              <a href="product?id=${p.id}">${p.name}</a>
            </h2>
            <span class="product-category">${p.category}</span>
            <div class="product-footer">
              <span class="product-price">${p.price} €</span>
              <form action="cart" method="post">
                <input type="hidden" name="productId" value="${p.id}"/>
                <input type="hidden" name="quantity" value="1"/>
                <button type="submit" class="btn-add">+ Add</button>
              </form>
            </div>
          </div>
        </div>
      </c:forEach>

    </section>


  </main>6

  </section> <%-- fin product-grid --%>

    </main>

    <%-- Why choose us - moved to bottom --%>
    <section class="why-us">
      <div class="why-us-grid">
        <div class="why-card">
          <div class="why-icon">🚚</div>
          <h3>Free Delivery</h3>
          <p>Free shipping on all orders, no minimum purchase required.</p>
        </div>
        <div class="why-card">
          <div class="why-icon">🔒</div>
          <h3>Secure Payment</h3>
          <p>Your payments are 100% secure with our encrypted system.</p>
        </div>
        <div class="why-card">
          <div class="why-icon">↩️</div>
          <h3>Easy Returns</h3>
          <p>Not satisfied? Return your order within 30 days for free.</p>
        </div>
        <div class="why-card">
          <div class="why-icon">⭐</div>
          <h3>Best Quality</h3>
          <p>All our products are carefully selected for the best quality.</p>
        </div>
      </div>
    </section>

    <%@ include file="footer.jsp" %>

  <script>
    // Image slider auto-play
    let currentSlide = 0;
    const slides = document.querySelectorAll('.hero-slide');
    const dots   = document.querySelectorAll('.dot');

    function goToSlide(index) {
      // Remove active from current
      slides[currentSlide].classList.remove('active');
      dots[currentSlide].classList.remove('active');

      // Set new slide
      currentSlide = index;
      slides[currentSlide].classList.add('active');
      dots[currentSlide].classList.add('active');
    }

    function nextSlide() {
      const next = (currentSlide + 1) % slides.length;
      goToSlide(next);
    }

    // Auto-play every 4 seconds
    setInterval(nextSlide, 4000);
  </script>

</body>
</html>