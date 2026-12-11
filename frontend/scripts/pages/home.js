const sessionData = {
  host: '',
  id: '',
  key: '',
}

function updateSessionData({ host, id, key }) {
  sessionData.host = host;
  sessionData.id = id;
  sessionData.key = key;
}

function updateModeAvailability() {
  const $main = document.querySelector('main');
  const $modeSetup = $main.querySelector('.mode-setup .mode-selection');
  const $modeButtons = $modeSetup.querySelectorAll('button');

  $modeButtons.forEach((button) => {
    button.disabled = (!sessionData.host || !sessionData.id);
  });
}

function updateSessionSetupData() {
  const $main = document.querySelector('main');
  const $sessionSetup = $main.querySelector('.session-setup .configs');
  const $hostInput = $sessionSetup.querySelector('input[name="session-host"]');
  const $idInput = $sessionSetup.querySelector('input[name="session-id"]');
  const $keyInput = $sessionSetup.querySelector('input[name="session-key"]');

  updateSessionData({
    host: $hostInput.value,
    id: $idInput.value,
    key: $keyInput.value,
  });

  updateModeAvailability();
}

