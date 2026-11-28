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

if ! cd "$root"; then
  exit 1
fi

export NODE_USE_SYSTEM_CA=1
if codegraph_path=$(
  if [ "$(command -v codegraph)" = codegraph ]; then
    unset -f codegraph || :
  fi
  command -v codegraph
); then
  exec "$codegraph_path" init --yes <&- >&2
fi
exec bun x @colbymchenry/codegraph init --yes <&- >&2
