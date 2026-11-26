#!/bin/bash
set -e
MISSKEY_VERSION="2026.11.1"

# 预校验
if [[ $# -gt 1 || ( $# -eq 1 && $1 != --check && $1 != --no-cache ) ]]; then
  echo "Usage: $0 [--check|--no-cache]" >&2
  exit 2
fi
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
for script in build.sh patches/*.sh; do
  bash -n "$script"
done

# 拉取源代码
echo "Downloading Misskey ${MISSKEY_VERSION} source..."
source_tmp="$(mktemp -d)"; trap 'rm -rf "$source_tmp"' EXIT
wget "https://github.com/misskey-dev/misskey/archive/refs/tags/${MISSKEY_VERSION}.tar.gz" -O "$source_tmp/source.tar.gz"
mkdir "$source_tmp/src"
tar -xzf "$source_tmp/source.tar.gz" --strip-components=1 -C "$source_tmp/src"
rm -rf src
mv "$source_tmp/src" src

# 编辑源代码
while read -r patch _; do
  [[ -n $patch && $patch != \#* ]] || continue
  echo "Applying ${patch} patch..."
  bash "patches/${patch}.sh" < /dev/null
done << WXW.CAT_MISSKEY_PATCHES
replace_icons                                     # 替换图标文件
replace_brand_color                               # 修改品牌颜色
replace_search_engine                             # 修改搜索引擎
streaming_media_hosts                             # 替换媒体资源网址
WXW.CAT_MISSKEY_PATCHES
echo "All patches applied."

# 编译 Misskey 镜像
[[ ${1:-} != --check ]] || exit 0
build_args=()
if [[ ${1:-} == --no-cache ]]; then
  build_args+=(--no-cache)
fi
echo "Building Misskey ${MISSKEY_VERSION} Docker image..."
docker buildx build "${build_args[@]}" -t wxwmoe/misskey -t "wxwmoe/misskey:${MISSKEY_VERSION}" src
