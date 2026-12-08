(() => {
  const systemDark = matchMedia("(prefers-color-scheme: dark)").matches;
  let theme;
  try {
    theme = localStorage.getItem("share-theme");
  } catch {
    // Some browsers block storage in private or embedded contexts.
  }
  document.documentElement.dataset.theme = theme === "light" || theme === "dark"
    ? theme
    : systemDark ? "dark" : "light";
  document.documentElement.classList.add("js");
})();
