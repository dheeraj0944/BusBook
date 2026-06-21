(() => {
  const STORAGE_KEY = "busbook_theme";

  function enforceLightMode() {
    document.documentElement.setAttribute("data-theme", "light");
    localStorage.setItem(STORAGE_KEY, "light");

    // Remove any old toggle button if present from previous builds.
    const toggle = document.getElementById("pdThemeToggle");
    if (toggle) {
      toggle.remove();
    }
  }

  document.addEventListener("DOMContentLoaded", enforceLightMode);
})();

