#!/usr/bin/env bash
# Keeps Claude Code remote control running for the vault, in tmux session "2b".
# Safe to call repeatedly: does nothing if the session already exists.
termux-wake-lock
. "$PREFIX/etc/profile.d/start-services.sh"
tmux has-session -t =2b 2>/dev/null && exit 0
tmux new-session -d -s 2b "while true; do proot-distro login debian --hostname white --termux-home --shared-tmp -- bash -lc 'cd ~/vault_personal && claude remote-control --spawn same-dir --no-create-session-in-dir'; sleep 15; done"
