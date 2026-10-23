function checkSplashRequirement() {
  console.log(window.pywebview)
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
      { opacity: 1, background: 'transparent' },
      { opacity: 1, background: 'transparent' },
      { opacity: 0, background: 'transparent' },
    ], {
      duration: 2500,
      fill: 'forwards',
    });

    setTimeout(() => {
      $splash.remove();
    }, 2600);
  }, 3000);
}


window.addEventListener('pywebviewready', function() {
  checkSplashRequirement();
})

