#!/usr/bin/env bash

# Originally from: https://github.com/CaptainMcCrank/SandboxedClaudeCode

DIR="$PWD"
echo "Running claude with read-access to \`${DIR}\`"

bwrap \
  --ro-bind /usr /usr \
  --ro-bind /lib /lib \
  --ro-bind /lib64 /lib64 \
  --ro-bind /bin /bin \
  --ro-bind /etc/resolv.conf /etc/resolv.conf \
  --ro-bind /etc/hosts /etc/hosts \
  --ro-bind /etc/ssl /etc/ssl \
  --ro-bind "$HOME/.local" "$HOME/.local" \
  --bind "$HOME/.claude" "$HOME/.claude" \
  --bind "$HOME/.claude.json" "$HOME/.claude.json" \
  --ro-bind "$DIR" "$DIR" \
  --proc /proc \
  --dev /dev \
  --setenv HOME "$HOME" \
  --setenv USER "$USER" \
  --share-net \
  --unshare-pid \
  --die-with-parent \
  --chdir "$DIR" \
  "$(which claude)" "$@"
