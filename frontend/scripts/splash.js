function checkSplashRequirement() {
  const $splash = document.getElementById("splash");

  const unmetRequirements = [
    !window.pywebview,
    !$splash,
  ];

  if (unmetRequirements.some((requirement) => requirement)) {
    setTimeout(checkSplashRequirement, 100);
    return;
  }

  setTimeout(() => {
    $splash.classList.remove("active");
  }, 2000);
}

