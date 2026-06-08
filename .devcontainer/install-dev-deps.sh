#!/usr/bin/env bash
set -euo pipefail

venv="${VENV:-.venv}"

if [ ! -f "$venv/.made" ]; then
  rm -rf "$venv"
  virtualenv -q --no-site-packages -p python2.7 "$venv"
  touch "$venv/.made"
fi

tmp_requirements="$(mktemp)"
trap 'rm -f "$tmp_requirements"' EXIT

grep -v -E '^uWSGI==' requirements.txt > "$tmp_requirements"

PIP_CONSTRAINT=.devcontainer/python2-constraints.txt \
  "$venv/bin/pip" install -r "$tmp_requirements"

touch "$venv/.installed"
mkdir -p static/images
touch .setup.made
