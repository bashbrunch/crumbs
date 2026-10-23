BUILD_SCRIPTS_PATH="scripts/build"

source "${BUILD_SCRIPTS_PATH}/deps.sh"

rm -rf builds
mkdir -p builds

os_list=$(ls "${BUILD_SCRIPTS_PATH}/systems" \
  | grep '^[^\.].*\.sh$' \
  | grep -o '[^\.]*\.' \
  | grep -o '^[^\.]*'
)

for os_name in $os_list; do
  echo "Building for OS: ${os_name}"
  source "${BUILD_SCRIPTS_PATH}/systems/${os_name}.sh"
  "build_${os_name}"
done

