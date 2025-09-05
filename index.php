<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Hardware Login</title>
  <script src="https://cdn.jsdelivr.net/npm/axios/dist/axios.min.js"></script>
  <script type="module" src="./js/login.js"></script>
  <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
    rel="stylesheet"
    integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
    crossorigin="anonymous"
  />
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">

  <script
    src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
    crossorigin="anonymous"
  ></script>

  <style>
    /* Background and card */
    body {
      background: linear-gradient(135deg, #1f1f2e, #28293d);
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .card {
      background-color: #12121d;
      border-radius: 16px;
      border: none;
      padding: 2rem;
      min-width: 350px;
      box-shadow: 0 8px 25px rgba(0,0,0,0.6);
    }

    h3 {
      color: #f5f5f5;
      font-weight: 600;
      letter-spacing: 1px;
    }

    /* Inputs */
    .form-control {
      background-color: #1f1f2e;
      border: 1px solid #33334a;
      color: #f5f5f5;
      border-radius: 8px;
      padding: 0.75rem 1rem;
      transition: border 0.3s, box-shadow 0.3s;
    }

    .form-control:focus {
      border-color: #0d6efd;
      box-shadow: 0 0 10px rgba(13, 110, 253, 0.5);
      background-color: #1f1f2e;
      color: #f5f5f5;
    }

    /* Button */
    .btn-primary {
      background-color: #0d6efd;
      border: none;
      border-radius: 8px;
      font-weight: 500;
      padding: 0.75rem;
      transition: background-color 0.3s, transform 0.2s;
    }
.is-invalid {
  border: 1px solid #ff4d4d !important;
  box-shadow: 0 0 5px rgba(255, 77, 77, 0.6);
}
.input-error {
  border: 1px solid #ff4d4d !important;
  box-shadow: 0 0 5px rgba(255, 77, 77, 0.6);
}

    .btn-primary:hover {
      background-color: #0b5ed7;
      transform: translateY(-2px);
    }

    /* Error message */
    #error {
      font-weight: 500;
      color: #ff6b6b;
    }

    /* Optional: subtle tech accent line */


    /* Responsive adjustments */
    @media (max-width: 400px) {
      .card {
        min-width: 90%;
        padding: 1.5rem;
      }
    }
    /* Logo styling */
.logo {
  width: 120px;       /* Adjust size as needed */
  height: 120px;
  object-fit: contain;
  border-radius: 12px; /* optional rounded corners */
}
.input-success {
  border: 1px solid #4dff88 !important;
  box-shadow: 0 0 5px rgba(77, 255, 136, 0.6);
}
  </style>
</head>

<body class="d-flex justify-content-center align-items-center vh-100">

<div class="card shadow">
  <!-- Logo at the top -->
  <img src="assets/2.png" alt="Hardware Inventory Logo" class="logo mx-auto d-block mb-3">

  <h3 class="text-center mb-3" style="font-family: Arial Black, Gadget, sans-serif; font-style: italic;">TECHNOBLAST</h3>
  <div class="mb-3">
    <input type="text" id="username" class="form-control" placeholder="Username">
  </div>
<div class="mb-3 position-relative">
  <input type="password" id="password" class="form-control" placeholder="Password">
  <button type="button" class="btn btn-sm btn-outline-secondary position-absolute top-50 end-0 translate-middle-y me-2" 
    onclick="togglePassword()" style="border: none; background: transparent;">
    <i id="eyeIcon" class="bi bi-eye text-light"></i>
  </button>
</div>

  <button class="btn btn-primary w-100" onclick="login()">Login</button>
  <div id="error" class="text-center mt-3"></div>
</div>

</body>
</html>

<script>
  function togglePassword() {
    const passwordInput = document.getElementById("password");
    const eyeIcon = document.getElementById("eyeIcon");

    if (passwordInput.type === "password") {
      passwordInput.type = "text";
      eyeIcon.classList.remove("bi-eye");
      eyeIcon.classList.add("bi-eye-slash");
    } else {
      passwordInput.type = "password";
      eyeIcon.classList.remove("bi-eye-slash");
      eyeIcon.classList.add("bi-eye");
    }
  }
</script>
