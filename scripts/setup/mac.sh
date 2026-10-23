SETUP_SCRIPTS_PATH="scripts/setup"

release_date="20261201"
python_version="3.12.16"
architecture="aarch64-apple-darwin-install_only"

source "${SETUP_SCRIPTS_PATH}/deps.sh"

rm -rf .venv
mkdir -p .venv

download_venv \
  "$release_date" \
  "$python_version" \
  "$architecture"

.venv/bin/pip install --quiet --upgrade pip
.venv/bin/pip install --quiet -r requirements.txt

