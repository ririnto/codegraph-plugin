#!/usr/bin/env sh

if [ -z "${1-.}" ]; then
  exit 0
fi

if [ "$(git -C "${1-.}" rev-parse --is-inside-work-tree 2>&1)" != "true" ]; then
  exit 0
fi

if ! root=$(git -C "${1-.}" rev-parse --show-toplevel); then
  exit 1
fi

if ! plugin_root=$(CDPATH='' cd "$(dirname "$0")/.." && pwd); then
  exit 1
fi

if ! cd "$root"; then
  exit 1
fi

export NODE_USE_SYSTEM_CA=1
if codegraph_path=$(command bun --config="$plugin_root/bunfig.toml" "$plugin_root/mcp.ts" --installed-path <&-); then
  if [ -n "$codegraph_path" ]; then
    exec "$codegraph_path" init --yes <&- >&2
  fi
else
  exit "$?"
fi
exec bun x @colbymchenry/codegraph init --yes <&- >&2
