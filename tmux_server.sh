#!/usr/bin/env bash
set -e

SESSION="finsky"

if ! tmux has-session -t "$SESSION" 2>/dev/null; then
    tmux new-session -d -s "$SESSION" -n servers 'ssh finsky'
    tmux split-window -h -t "$SESSION:servers" 'ssh finsky2'
    tmux select-layout -t "$SESSION:servers" even-horizontal
fi

tmux attach-session -t "$SESSION"
