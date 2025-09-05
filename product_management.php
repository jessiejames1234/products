<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Smooth Sidebar Menu</title>
  <script type="module" src="js/product.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>
      
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous" />
  
  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
  
  <!-- Bootstrap Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">
<link rel="stylesheet" href="css/other.css">


<style>
/* Smooth dropdown animation */
.dropdown-menu {
  opacity: 0;
  transform: translateY(-5px);
  transition: opacity 0.25s ease, transform 0.25s ease;
  display: block; /* avoid flicker */
  visibility: hidden;
}

.dropdown-menu.show {
  opacity: 1;
  transform: translateY(0);
  visibility: visible;
}

.sort-arrows {
  display: flex;
  flex-direction: column;
  line-height: 0.8;
  font-size: 0.7rem;
  opacity: 0.4;
}

.sort-arrows .arrow.active {
  color: #000000; /* blue highlight for active */
  opacity: 1;
  font-weight: bold;
}
/* Footer bar */
.table-footer,
.d-flex.flex-wrap.justify-content-between.align-items-center {
  background: #f9fafb; /* light gray background */
  border-top: 1px solid #e5e7eb;
  padding: 0.5rem 1rem;
  font-size: 0.85rem;
}

/* "Showing X to Y" text */
#table-info {
  color: #6b7280; /* muted gray */
  font-size: 0.85rem;
  margin: 0;
}

/* Rows per page dropdown */
#rows-per-page-footer {
  border: 1px solid #d1d5db;
  border-radius: 6px;
  background: #fff;
  font-size: 0.8rem;
  padding: 0.25rem 1.5rem 0.25rem 0.5rem;
  cursor: pointer;
  transition: border-color 0.2s ease, box-shadow 0.2s ease;
}

#rows-per-page-footer:focus {
  border-color: #3b82f6;
  box-shadow: 0 0 0 2px rgba(59,130,246,0.3);
}

/* Pagination */
.pagination {
  margin: 0;
  gap: 0.25rem; /* spacing between buttons */
}

.pagination .page-link {
  border: 1px solid #d1d5db;
  background: #fff;
  color: #374151;
  font-size: 0.8rem;
  padding: 0.25rem 0.6rem;
  border-radius: 6px;
  transition: all 0.2s ease;
}

/* Hover */
.pagination .page-link:hover {
  background: #f3f4f6;
  color: #111827;
  border-color: #9ca3af;
}

/* Active */
.pagination .page-item.active .page-link {
  background: #2563eb; /* blue */
  color: #fff;
  border-color: #2563eb;
  font-weight: 500;
}

/* Disabled */
.pagination .page-item.disabled .page-link {
  background: #f9fafb;
  color: #9ca3af;
  border-color: #e5e7eb;
}
/* Stat cards wrapper */
#product-stats {
  padding: 1rem;
  background: #f9fafb; /* subtle gray to separate from table */
  border-bottom: 1px solid #e5e7eb;
}

/* Each stat card */
#product-stats .card {
  background: #ffffff;
  border-radius: 0.75rem;
  transition: transform 0.2s ease, box-shadow 0.2s ease;
}

/* Hover effect */
#product-stats .card:hover {
  transform: translateY(-4px);
  box-shadow: 0 6px 18px rgba(0,0,0,0.08);
}

/* Title text */
#product-stats h6 {
  font-size: 0.9rem;
  font-weight: 600;
  color: #6b7280; /* muted gray */
  margin-bottom: 0.5rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

/* Value text */
#product-stats h4 {
  font-size: 1.6rem;
  font-weight: 700;
  margin: 0;
}

/* Colors for each box */
#stat-total-products {
  color: #2563eb; /* blue */
}

#stat-active-products {
  color: #22c55e; /* green */
}

#stat-inactive-products {
  color: #ef4444; /* red */
}

#stat-extra {
  color: #6b7280; /* gray (placeholder) */
}

</style>
</head>

<body>

<!-- Mobile Navbar -->
<nav class="navbar navbar-dark bg-dark d-md-none">
  <div class="container-fluid">
    <button class="btn btn-outline-light" type="button" data-bs-toggle="offcanvas" data-bs-target="#sidebarOffcanvas">
      <i class="bi bi-list"></i> Menu
    </button>
    <span class="navbar-text text-light fw-semibold">Admin Panel</span>
  </div>
</nav>

<div class="container-fluid">
  <div class="row flex-nowrap">

    <!-- Sidebar -->
    <div class="col-auto col-md-3 col-lg-2 px-0 sidebar d-none d-md-flex flex-column" id="sidebarContent">
      <!-- Profile section -->
      <div class="profile-info d-flex align-items-center gap-3 mb-4">
<img
  src="assets/1.jpg"
  alt="Admin Profile"
  class="profile-image rounded-circle"
  style="width: 70px; height: 70px; object-fit: cover; user-select: none; box-shadow: 0 0 8px rgb(37 99 235 / 0.5);"
/>
<div class="status-text">
  <div class="fw-semibold fs-6 text-light mb-1">Admin</div>
  <div class="online-status d-flex align-items-center gap-2">
    <span class="online-dot"></span>
    <small class="fw-semibold" style="font-size:0.8rem;">Online</small>
  </div>
</div>

      </div>

      <a href="product_management.php"><i class="bi bi-card-list"></i>Products</a>

    </div>
    <!-- Offcanvas Sidebar for Mobile -->
    <div class="offcanvas offcanvas-start sidebar text-bg-dark d-md-none" tabindex="-1" id="sidebarOffcanvas">
      <div class="offcanvas-header">
        <h5 class="offcanvas-title">Menu</h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="offcanvas"></button>
      </div>
      <div class="offcanvas-body p-0" id="offcanvasContent"></div>
    </div>

    <!-- Main Content -->
    <div class="col" style="padding: 0px;">
<div class="header d-flex justify-content-end align-items-center gap-3 limited-width">
  
  <!-- Notification Icon -->
  <div class="position-relative">
    <i class="bi bi-bell-fill text-white fs-5"></i>
    <!-- Optional notification badge -->

  </div>

  <!-- Username -->
  <span id="logged-user" class="text-white">Admin</span>

  <!-- Dropdown with three-dot icon -->
<div class="dropdown">
  <button class="btn btn-secondary btn-sm dropdown-toggle" type="button" id="userDropdown" data-bs-toggle="dropdown" aria-expanded="false" style="background:none; border:none; color:white;">
    <i class="bi bi-three-dots-vertical"></i>
  </button>

  <ul class="dropdown-menu dropdown-menu-end dropdown-animate" aria-labelledby="userDropdown">
    <li>
      
      <button class="dropdown-item logout-btn" id="btn-logout">
        <i class="bi bi-box-arrow-right me-1"></i> Logout
      </button>
    </li>
  </ul>
</div>

</div>

<div class="card m-4 mt-4 shadow-sm border-0" style="border-radius:0.75rem; overflow:hidden;">
  <!-- Card header styled to match nav -->
  <div class="card-header d-flex flex-wrap justify-content-between align-items-center gap-3"
       style="background: #1e293b; transition: background-color 0.3s ease; color:white; padding:1rem 1.25rem;">
    <h3 class="m-0 fw-bold" style="color: #cbd5e1;"><i class="bi bi-box-seam me-2" style="color: #3b82f6;"></i> Product Management</h3>
<div class="btn-group">
<button id="btn-add-product" class="btn btn-primary fw-semibold shadow-sm">
  <i class="bi bi-plus-circle"></i> Add New Product
</button>



</div>

  </div>
<div class="card m-4 mt-4 shadow-sm border-0" style="border-radius:0.75rem; overflow:hidden;">
  <!-- Stats Boxes Row -->
<div class="row" id="product-stats" style="background-color: transparent;">
  <div class="col-6 col-md-3" style="background-color: transparent;">
    <div class="card shadow-sm border-0 rounded-3 text-center p-3">
      <h6 class=" mb-1" style="font-weight: bolder; color: black;">Total Products</h6>
      <h4 id="stat-total-products" class="fw-bold text-primary mb-0">0</h4>
    </div>
  </div>
  <div class="col-6 col-md-3">
    <div class="card shadow-sm border-0 rounded-3 text-center p-3">
      <h6 class="mb-1" style="font-weight: bolder; color: black;">Active</h6>
      <h4 id="stat-active-products" class="fw-bold text-primary mb-0">0</h4>
    </div>
  </div>
  <div class="col-6 col-md-3">
    <div class="card shadow-sm border-0 rounded-3 text-center p-3">
      <h6 class="mb-1" style="font-weight: bolder; color: black;">Inactive</h6>
      <h4 id="stat-inactive-products" class="fw-bold text-primary mb-0">0</h4>
    </div>
  </div>
  <div class="col-6 col-md-3">
    <div class="card shadow-sm border-0 rounded-3 text-center p-3">
      <h6 class=" mb-1" style="font-weight: bolder; color: black;">Coming Soon</h6>
      <h4 id="stat-extra" class="fw-bold text-primary mb-0">0</h4>
    </div>
  </div>
</div>

</div>
  <!-- Card body with table -->
<div class="card-body p-0" style="background-color:#f8fafc;">
    
  <!-- Top controls (search only) -->
  <div class="d-flex flex-wrap justify-content-between align-items-center mb-3 gap-2 p-2 bg-white shadow-sm rounded">
    <!-- Search Input -->
    <div class="flex-grow-1 me-2" style="min-width:200px;">
      <div class="input-group input-group-sm">
        <span class="input-group-text bg-primary text-white"><i class="bi bi-search"></i></span>
        <input type="text" id="table-search" placeholder="Search products..." class="form-control">
      </div>
      
    </div>
    
  </div>
<div id="notifBox" class="mt-2"></div>

  <!-- Table -->
    <div id="products-table-div" class="table-responsive"></div>
  <!-- Footer controls (entries text + rows per page + pagination) -->
  <div class="d-flex flex-wrap justify-content-between align-items-center p-2 bg-white border-top small">
    <!-- Showing entries text -->
    <div id="table-info" class="text-muted"></div>

    <!-- Right controls: rows per page + pagination -->
    <div class="d-flex align-items-center gap-3">
      <!-- Rows per page -->
      <div class="d-flex align-items-center gap-2">
        <label for="rows-per-page-footer" class="mb-0 text-muted">Show</label>
        <select id="rows-per-page-footer" class="form-select form-select-sm w-auto">
          <option value="5">5</option>
          <option value="10" selected>10</option>
          <option value="25">25</option>
          <option value="50">50</option>
        </select>
        <span class="text-muted">entries</span>
      </div>

      <!-- Pagination -->
      <nav>
        <ul id="pagination" class="pagination pagination-sm mb-0"></ul>
      </nav>
    </div>
  </div>
</div>

</div>



      <!-- Modal -->
      <div class="modal fade" id="blank-modal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered modal-fullscreen-sm-down">
          <div class="modal-content">
            <div class="modal-header">
              <h5 class="modal-title" id="blank-modal-title">Modal Title</h5>
              <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="blank-main-div"></div>
            <div class="modal-footer" id="blank-modal-footer"></div>
          </div>
        </div>
      </div>
    </div>

  </div>
</div>

<script>
  // Sidebar open state save
  const sidebarDetails = document.querySelectorAll(".sidebar details");
  function saveOpenMenus() {
    const openMenus = [];
    sidebarDetails.forEach((el, index) => {
      if (el.open) openMenus.push(index);
    });
    localStorage.setItem("openSidebarMenus", JSON.stringify(openMenus));
  }
  sidebarDetails.forEach((el) => el.addEventListener("toggle", saveOpenMenus));
  window.addEventListener("DOMContentLoaded", () => {
    const openMenus = JSON.parse(localStorage.getItem("openSidebarMenus") || "[]");
    sidebarDetails.forEach((el, index) => {
      if (openMenus.includes(index)) el.setAttribute("open", true);
      else el.removeAttribute("open");
    });

    // Clone desktop sidebar into offcanvas for mobile
    const sidebarHTML = document.getElementById("sidebarContent").innerHTML;
    document.getElementById("offcanvasContent").innerHTML = sidebarHTML;
  });
  window.addEventListener("beforeunload", saveOpenMenus);
</script>

</body>
</html>
