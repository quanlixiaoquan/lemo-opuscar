#!/bin/sh
# [INPUT]: 依赖插件内自带的 library/（与 .edition 戳对照）；依赖 $LIB/tools/setup.sh（转交执行）
# [OUTPUT]: 把内置 library 拷到工作目录（默认 ~/.lemo-opuscar），打印 LIB 路径并转交 setup.sh
# [POS]: directory 版插件的唯一入口脚本。setup.sh 只搬运内置库，library-setup.sh 管依赖安装。
# [PROTOCOL]: 变更时更新此头部，然后检查 CLAUDE.md
# Lemo-Opuscar skill (plugin directory edition): put the bundled library in its working folder, then print its path.
#   sh setup.sh                    copy the library that ships with this plugin (when it is new or changed) → LIB=<path>
#   sh setup.sh deps [voice] [music]
#                                  the same, then install packages (see the library's tools/setup.sh)
# The library ships inside the plugin; nothing is cloned or fetched here. It is copied out because the packages
# (node_modules/, .venv/) and the models it downloads later should survive plugin updates.
# LEMO_OPUSCAR_HOME = the working folder (default ~/.lemo-opuscar).
set -e
SRC=$(cd "$(dirname "$0")/../library" && pwd -P)
LIB=${LEMO_OPUSCAR_HOME:-$HOME/.lemo-opuscar}
case "$LIB" in /*) ;; *) LIB=$(pwd)/$LIB ;; esac

stamp=$(cat "$SRC/.edition" 2>/dev/null || echo unknown)
if [ "$(cat "$LIB/.edition" 2>/dev/null)" != "$stamp" ]; then
  if [ -e "$LIB" ] && [ -n "$(ls -A "$LIB" 2>/dev/null)" ] && [ ! -f "$LIB/.edition" ]; then
    echo "✗ $LIB exists and is not a Lemo-Opuscar library folder. Set LEMO_OPUSCAR_HOME to another folder."; exit 1
  fi
  mkdir -p "$LIB"
  # copy over the old files; packages and downloaded models (node_modules/, .venv/, core/tts/*.onnx…) stay
  cp -R "$SRC/." "$LIB/"
  echo "✓ library $stamp ready in $LIB"
fi
LIB=$(cd "$LIB" && pwd -P)
exec sh "$LIB/tools/setup.sh" "$@"
