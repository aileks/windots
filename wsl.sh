#!/usr/bin/env bash
set -Eeuo pipefail

if [[ $EUID == 0 || -z ${WSL_DISTRO_NAME:-} || $(uname -m) != x86_64 ]]; then
  echo 'Run this as your regular Ubuntu user in WSL 2 on x64.' >&2
  exit 1
fi

version=v0.9.7
sha256=281c64f6079598de1a455292d533f3ae21837980a3d3012074bc14ad695325d8
agent=$HOME/.local/bin/wsl2-ssh-agent
startup='eval "$("$HOME/.local/bin/wsl2-ssh-agent")"'

sudo apt-get update
sudo apt-get install -y --no-upgrade git openssh-client curl ca-certificates

if [[ ! -x $agent ]] || ! printf '%s  %s\n' "$sha256" "$agent" | sha256sum -c --status - 2>/dev/null; then
  work=$(mktemp -d)
  trap 'rm -rf -- "$work"' EXIT
  curl -fsSL "https://github.com/mame/wsl2-ssh-agent/releases/download/$version/wsl2-ssh-agent" -o "$work/agent"
  printf '%s  %s\n' "$sha256" "$work/agent" | sha256sum -c -
  install -D -b -m 755 "$work/agent" "$agent"
fi

if ! grep -Fxq -- "$startup" "$HOME/.bashrc" 2>/dev/null; then
  printf '\n%s\n' "$startup" >> "$HOME/.bashrc"
fi
echo 'Open a new Ubuntu shell to use the Windows SSH agent.'
