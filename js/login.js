const baseApiUrl = "http://localhost/hardware/api";

window.login = async function () {
  const usernameEl = document.getElementById("username");
  const passwordEl = document.getElementById("password");
  const errorDiv = document.getElementById("error");

  const username = usernameEl.value.trim();
  const password = passwordEl.value.trim();

  // Reset borders (from previous login attempt)
  usernameEl.classList.remove("input-error", "input-success");
  passwordEl.classList.remove("input-error", "input-success");
  errorDiv.textContent = "";

  let hasError = false;

  if (!username) {
    usernameEl.classList.add("input-error");
    hasError = true;
  }
  if (!password) {
    passwordEl.classList.add("input-error");
    hasError = true;
  }

  if (hasError) {
    errorDiv.textContent = "Please fill out all fields.";
    return;
  }

  try {
    const res = await axios.post(`${baseApiUrl}/login.php`, { username, password });
    const data = res.data;

    if (data.status === "success") {
      // ✅ Turn inputs green
      usernameEl.classList.add("input-success");
      passwordEl.classList.add("input-success");

      sessionStorage.setItem("user", JSON.stringify({
        user_id: data.user_id,
        staff_id: data.staff_id,
        name: data.name,
        role: data.role,
        assigned_warehouse_id: data.assigned_warehouse_id || null
      }));

      showToast(`Welcome back, ${data.name}!`);

      setTimeout(() => {
        switch (data.role) {
          case "admin":
            window.location.href = "product_management.php";
            break;
          default:
            errorDiv.textContent = "Invalid role assigned.";
        }
      }, 1800);
    } else {
      // ❌ Invalid credentials → mark both fields red
      usernameEl.classList.add("input-error");
      passwordEl.classList.add("input-error");
      errorDiv.textContent = data.message || "Invalid username or password.";
    }
  } catch (err) {
    errorDiv.textContent = "Something went wrong.";
    console.error(err);
  }
};

// 🔹 Remove red border when typing
document.addEventListener("DOMContentLoaded", () => {
  const usernameEl = document.getElementById("username");
  const passwordEl = document.getElementById("password");

[usernameEl, passwordEl].forEach(el => {
  el.addEventListener("input", () => {
    usernameEl.classList.remove("input-error");
    passwordEl.classList.remove("input-error");
  });
});

});

// 🔹 Toast (unchanged)
function showToast(message) {
  let container = document.getElementById("toast-container");
  if (!container) {
    container = document.createElement("div");
    container.id = "toast-container";
    container.style.position = "fixed";
    container.style.top = "20px";
    container.style.right = "20px";
    container.style.zIndex = "9999";
    container.style.display = "flex";
    container.style.flexDirection = "column";
    container.style.gap = "10px";
    document.body.appendChild(container);
  }

  const toast = document.createElement("div");
  toast.style.background = "#0d6efd";
  toast.style.color = "#fff";
  toast.style.padding = "1rem 1.5rem";
  toast.style.borderRadius = "12px";
  toast.style.boxShadow = "0 8px 20px rgba(0,0,0,0.5)";
  toast.style.fontWeight = "500";
  toast.style.minWidth = "250px";
  toast.style.opacity = "0";
  toast.style.transform = "translateX(100%)";
  toast.style.transition = "all 0.5s ease";

  toast.textContent = message;
  container.appendChild(toast);

  requestAnimationFrame(() => {
    toast.style.opacity = "1";
    toast.style.transform = "translateX(0)";
  });

  setTimeout(() => {
    toast.style.opacity = "0";
    toast.style.transform = "translateX(100%)";
    toast.addEventListener("transitionend", () => toast.remove());
  }, 3000);
}
