const statusToggle = document.querySelector("#statusToggle");
const statusText = document.querySelector("#statusText");

const savedStatus = localStorage.getItem("launchPanelStatus");

function setLaunched(isLaunched) {
  statusToggle.setAttribute("aria-pressed", String(isLaunched));

  if (isLaunched) {
    statusText.textContent = "Запущено: первая версия готова к просмотру.";
    statusToggle.textContent = "Вернуть в черновик";
    localStorage.setItem("launchPanelStatus", "launched");
    return;
  }

  statusText.textContent = "Черновик: первая версия собрана.";
  statusToggle.textContent = "Отметить как запущено";
  localStorage.setItem("launchPanelStatus", "draft");
}

setLaunched(savedStatus === "launched");

statusToggle.addEventListener("click", () => {
  const isLaunched = statusToggle.getAttribute("aria-pressed") === "true";
  setLaunched(!isLaunched);
});
