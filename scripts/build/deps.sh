download_runtime() {
  local save_dir=$1
  local release_date=$2
  local python_version=$3
  local architecture=$4

  local git_provider="https://github.com/"
  local standalone_python_repo="astral-sh/python-build-standalone"
  local release_path="/releases/download/${release_date}/"
  local build_name="${python_version}+${release_date}"
  local target_name="cpython-${build_name}-${architecture}.tar.gz"

  local repo_url="${git_provider}${standalone_python_repo}"
  local file_path="${release_path}${target_name}"
  local target_url="${repo_url}${file_path}"

  curl -fsSL ${target_url} | tar -xz -C "${save_dir}"
}

