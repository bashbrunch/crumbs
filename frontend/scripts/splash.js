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
    $splash.animate([
      { opacity: 1, background: 'var(--color-shine)' },
      { opacity: 0, background: 'transparent' },
    ], {
      duration: 1500,
      fill: 'forwards',
    });

    setTimeout(() => {
      $splash.remove();
    }, 1600);
  }, 2000);
}

