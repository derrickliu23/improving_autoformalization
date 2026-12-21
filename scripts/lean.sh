#!/bin/bash
# Run Lean in the same Lean + Mathlib build the evaluation uses (Lean 4.22.0-rc3, the paper's Mathlib commit).
#   scripts/lean.sh path/to/file.lean      compile a file (any other `lean` arguments work too)
#   scripts/lean.sh --project              print the project folder, to open in VS Code with the Lean 4 extension
# The project is the one LeanInteract built under .venv (created on first use of `autoformal`). Set
# LEAN_TOOLCHAIN=v4.8.0 for the other environment, or LEAN_PROJECT=/path to use a different Lake project.
root="$(cd "$(dirname "$0")/.." && pwd)"
dir="${LEAN_PROJECT:-}"
if [ -z "$dir" ]; then
  for d in "$root"/.venv/lib/python*/site-packages/lean_interact/cache/tmp_projects/"${LEAN_TOOLCHAIN:-v4.22.0-rc3}"/*/; do
    [ -f "$d/lakefile.lean" ] && dir="${d%/}"
  done
fi
if [ -z "$dir" ]; then
  echo "no Lean project found; run once: .venv/bin/python -c 'from autoformal.lean.environments import repl_config; from lean_interact import AutoLeanServer; AutoLeanServer(config=repl_config())'" >&2
  exit 1
fi
if [ "$1" = "--project" ]; then echo "$dir"; exit 0; fi
args=()
for a in "$@"; do  # the project is entered below, so make existing relative paths absolute first
  if [ -e "$a" ]; then args+=("$(cd "$(dirname "$a")" && pwd)/$(basename "$a")"); else args+=("$a"); fi
done
cd "$dir" && exec lake env lean "${args[@]}"
