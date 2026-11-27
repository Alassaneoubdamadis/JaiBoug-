const screens = document.querySelectorAll(".screen");
const navButtons = document.querySelectorAll(".screen-nav button");

function showScreen(id) {
  screens.forEach((s) => s.classList.toggle("active", s.id === id));
  navButtons.forEach((b) => b.classList.toggle("active", b.dataset.screen === id));
  const banner = document.getElementById("banner-approche");
  const overlay = document.getElementById("overlay-now");
  if (banner) banner.classList.add("hidden");
  if (overlay) overlay.classList.add("hidden");
}

document.querySelectorAll("[data-screen]").forEach((el) => {
  el.addEventListener("click", () => showScreen(el.dataset.screen));
});

document.getElementById("btn-approche")?.addEventListener("click", () => {
  document.getElementById("overlay-now")?.classList.add("hidden");
  document.getElementById("banner-approche")?.classList.remove("hidden");
});

document.getElementById("btn-now")?.addEventListener("click", () => {
  document.getElementById("banner-approche")?.classList.add("hidden");
  document.getElementById("overlay-now")?.classList.remove("hidden");
});

document.getElementById("dismiss-now")?.addEventListener("click", () => {
  document.getElementById("overlay-now")?.classList.add("hidden");
});
