#!/usr/bin/env bash

root="$(builtin cd "$(dirname "$0")/.." && pwd)" || exit
export GVM_ROOT="$root" GVM_DEBUG=0
fixture="$(mktemp -d)" || exit
trap 'rm -rf -- "$fixture"' EXIT
target="$fixture/project with spaces"
mkdir -p "$target" || exit

check_cd() (
    builtin cd "$fixture" || exit
    if [[ $1 == custom ]]; then
        cd() { builtin cd "$@"; }
    fi
    source "$GVM_ROOT/scripts/env/cd" || exit
    gvm() { return 0; }

    cd -- "$target" || exit 1
    if [[ $PWD != "$target" ]]; then
        printf 'Expected directory %s, got %s\n' "$target" "$PWD" >&2
        exit 1
    fi
)

check_cd builtin && check_cd custom
