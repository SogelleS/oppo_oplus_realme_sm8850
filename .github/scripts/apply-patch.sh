#!/usr/bin/env bash
set -eu

patch_file=$1
strip=${2:-1}

# GNU patch 对空输入也可能返回成功。
if [[ ! -f "$patch_file" || ! -s "$patch_file" ]]; then
  echo "::error::补丁不存在或为空：$patch_file（目录：$PWD）"
  exit 1
fi

echo "正在应用补丁：$patch_file"
patch --batch --forward -p"$strip" -F 3 -i "$patch_file" || {
  status=$?
  echo "::error::补丁应用失败：$patch_file（目录：$PWD，退出码：$status）"
  exit "$status"
}
