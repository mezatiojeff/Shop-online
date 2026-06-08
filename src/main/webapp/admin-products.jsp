<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin - Products</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css"/>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin.css"/>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
</head>
<body>
<div class="admin-layout">

  <%@ include file="admin-sidebar.jsp" %>

  <main class="admin-main">
    <div class="admin-topbar">
      <h1>Products</h1>
    </div>

    <%-- Add product form --%>
    <div class="admin-card" style="margin-bottom:24px">
      <h3 style="margin-bottom:16px;font-size:15px;font-weight:700">➕ Add New Product</h3>
      <form action="${pageContext.request.contextPath}/admin" method="post" class="admin-form">
        <input type="hidden" name="action" value="addProduct"/>
        <div class="form-row">
          <div class="form-group">
            <label>Name</label>
            <input type="text" name="name" required placeholder="Product name"/>
          </div>
          <div class="form-group">
            <label>Category</label>
            <select name="category" required>
              <option value="Electronics">Electronics</option>
              <option value="Clothing">Clothing</option>
              <option value="Home">Home</option>
              <option value="Sport">Sport</option>
            </select>
          </div>
          <div class="form-group">
            <label>Price (€)</label>
            <input type="number" name="price" step="0.01" required placeholder="0.00"/>
          </div>
          <div class="form-group">
            <label>Stock</label>
            <input type="number" name="stock" required placeholder="0"/>
          </div>
        </div>
        <div class="form-row">
          <div class="form-group" style="flex:2">
            <label>Description</label>
            <input type="text" name="description" placeholder="Product description"/>
          </div>
          <div class="form-group" style="flex:2">
            <label>Image URL</label>
            <input type="text" name="image" placeholder="https://..."/>
          </div>
        </div>
        <button type="submit" class="btn-admin">Add Product</button>
      </form>
    </div>

    <%-- Products table --%>
    <div class="admin-card">
      <h3 style="margin-bottom:16px;font-size:15px;font-weight:700">📦 All Products</h3>
      <table class="admin-table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Image</th>
            <th>Name</th>
            <th>Category</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="p" items="${products}">
            <tr>
              <td>#${p.id}</td>
              <td>
                <img src="${not empty p.image ? p.image : 'images/placeholder.png'}"
                     alt="${p.name}" class="admin-product-img"/>
              </td>
              <td>${p.name}</td>
              <td><span class="badge-cat">${p.category}</span></td>
              <td>${p.price} €</td>
              <td>${p.stock}</td>
              <td>
                <%-- Edit button --%>
                <button class="btn-edit" onclick="openEdit(
                  '${p.id}','${p.name}','${p.category}',
                  '${p.price}','${p.stock}',
                  '${p.description}','${p.image}')">
                  <i class="fas fa-edit"></i> Edit
                </button>

                <%-- Delete button --%>
                <form action="${pageContext.request.contextPath}/admin"
                      method="post" style="display:inline">
                  <input type="hidden" name="action" value="deleteProduct"/>
                  <input type="hidden" name="id"     value="${p.id}"/>
                  <button type="submit" class="btn-delete"
                          onclick="return confirm('Delete this product?')">
                    <i class="fas fa-trash"></i> Delete
                  </button>
                </form>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>

  </main>
</div>

<%-- Edit Product Modal --%>
<div id="editModal" class="modal-overlay" style="display:none">
  <div class="modal-box">
    <div class="modal-header">
      <h3>Edit Product</h3>
      <button onclick="closeEdit()" class="modal-close">✕</button>
    </div>
    <form action="${pageContext.request.contextPath}/admin" method="post" class="admin-form">
      <input type="hidden" name="action" value="updateProduct"/>
      <input type="hidden" name="id"     id="edit-id"/>
      <div class="form-row">
        <div class="form-group">
          <label>Name</label>
          <input type="text" name="name" id="edit-name" required/>
        </div>
        <div class="form-group">
          <label>Category</label>
          <select name="category" id="edit-category">
            <option value="Electronics">Electronics</option>
            <option value="Clothing">Clothing</option>
            <option value="Home">Home</option>
            <option value="Sport">Sport</option>
          </select>
        </div>
        <div class="form-group">
          <label>Price (€)</label>
          <input type="number" name="price" id="edit-price" step="0.01" required/>
        </div>
        <div class="form-group">
          <label>Stock</label>
          <input type="number" name="stock" id="edit-stock" required/>
        </div>
      </div>
      <div class="form-row">
        <div class="form-group" style="flex:2">
          <label>Description</label>
          <input type="text" name="description" id="edit-description"/>
        </div>
        <div class="form-group" style="flex:2">
          <label>Image URL</label>
          <input type="text" name="image" id="edit-image"/>
        </div>
      </div>
      <button type="submit" class="btn-admin">
        <i class="fas fa-save"></i> Save Changes
      </button>
    </form>
  </div>
</div>

<script>
  // Open edit modal with product data
  function openEdit(id, name, category, price, stock, description, image) {
    document.getElementById('edit-id').value          = id;
    document.getElementById('edit-name').value        = name;
    document.getElementById('edit-category').value    = category;
    document.getElementById('edit-price').value       = price;
    document.getElementById('edit-stock').value       = stock;
    document.getElementById('edit-description').value = description;
    document.getElementById('edit-image').value       = image;
    document.getElementById('editModal').style.display = 'flex';
  }

  // Close edit modal
  function closeEdit() {
    document.getElementById('editModal').style.display = 'none';
  }

  // Close modal when clicking outside
  document.getElementById('editModal').addEventListener('click', function(e) {
    if (e.target === this) closeEdit();
  });

</script>
</body>
</html>