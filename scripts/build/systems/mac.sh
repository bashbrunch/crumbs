build_dir="builds/mac"
app_name="Crumbs.app"

setup_app_dir() {
  mkdir -p \
    "${build_dir}/${app_name}/Contents/MacOS" \
    "${build_dir}/${app_name}/Contents/Resources" \
    "${build_dir}/AppIcon.iconset"

  cp "${BUILD_SCRIPTS_PATH}/resources/mac/Info.plist" \
    "${build_dir}/${app_name}/Contents/Info.plist"

  cp "${BUILD_SCRIPTS_PATH}/resources/mac/crumbs.sh" \
    "${build_dir}/${app_name}/Contents/MacOS/Crumbs"

  chmod +x "${build_dir}/${app_name}/Contents/MacOS/Crumbs"

  cp -r "src" "${build_dir}/${app_name}/Contents/Resources/src"
  cp -r "frontend" "${build_dir}/${app_name}/Contents/Resources/frontend"
}

icon_name() {
  path_prefix="${build_dir}/AppIcon.iconset/icon"
  size=$1
  x2=$2

  if [[ -z "$x2" || "$x2" = "0" ]]; then
    printf "${path_prefix}_${size}x${size}.png"
  else
    printf "${path_prefix}_${size}x${size}@2x.png"
  fi
}

generate_icons() {
  for size in 16 32 128 256 512; do
    size1=$size
    size2=$((size * 2))

    for x2 in 0 1; do
      sips \
        -z $size1 $size1 \
        logo.png \
        --out $(icon_name $size $x2) \
        > /dev/null
    done
  done

  iconutil -c icns "${build_dir}/AppIcon.iconset" \
    -o "${build_dir}/${app_name}/Contents/Resources/AppIcon.icns"

  rm -rf "${build_dir}/AppIcon.iconset"
}

build_mac() {
  echo "Setting up build directory"

  setup_app_dir
  generate_icons

  echo "Downloading Python runtime"

  release_date="20261201"
  python_version="3.12.16"
  architecture="aarch64-apple-darwin-install_only"
  python_path="${build_dir}/${app_name}/Contents/Resources"

  download_runtime \
    "$python_path" \
    "$release_date" \
    "$python_version" \
    "$architecture"

  echo "Installing dependencies"

  pip_path="${python_path}/python/bin/pip"

  "${pip_path}" install --quiet --upgrade pip
  "${pip_path}" install --quiet -r requirements.txt
}

