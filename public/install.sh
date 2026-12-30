#!/bin/sh
# Runs the installer of the Perry repository, so this file never goes out of date.
#   curl -fsSL https://perryts.com/install.sh | sh
script=$(curl -fsSL https://raw.githubusercontent.com/PerryTS/perry/main/packaging/install.sh) || {
  echo "Error: could not download the Perry installer from GitHub." >&2
  exit 1
}
printf '%s\n' "$script" | sh -s -- "$@"
