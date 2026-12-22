#!/usr/bin/env bash
# Reach Tailscale-only hosts (Grafana, Metabase) from spot seats via HQ.
#   HQ  : ts-forward.py listens on 127.0.0.1:18443/18444 and pipes raw TCP to the hosts.
#   seat: `coder port-forward $HQ` maps 127.0.0.11/12:443 to those ports; /etc/hosts points the names there.
# Idempotent: safe to run on every boot.
set -u
DIR="$(cd "$(dirname "$0")" && pwd)"
HQ="${HQ_WORKSPACE:-sahil-hq}"
listening() { (exec 3<>"/dev/tcp/$1/$2") 2>/dev/null; }

if [ -f "$HOME/.agent-pool-hq" ]; then
  # Background only the python, not `listening || python` as a list: a backgrounded
  # list runs in a subshell that keeps this script's stdout (coder's dotfiles | tee
  # pipe) open, so the startup script never ends and HQ stays "starting" forever.
  if ! listening 127.0.0.1 18443; then
    setsid nohup python3 "$DIR/ts-forward.py" >/tmp/ts-forward.log 2>&1 </dev/null &
  fi
fi

if [ -f "$HOME/.agent-pool-seat" ]; then
  grep -q "# hq-forward" /etc/hosts || printf '%s\n' \
    "127.0.0.11 grafana.prd-us.internal.zamp.dev # hq-forward" \
    "127.0.0.12 metabase.prd-us.internal.zamp.dev # hq-forward" | sudo tee -a /etc/hosts >/dev/null
  if ! listening 127.0.0.12 443; then
    # coder binary path changes when the agent restarts, so resolve it on every retry.
    sudo setsid nohup bash -c '
      while true; do
        C=$(command -v coder || ls /tmp/coder.*/coder 2>/dev/null | head -1)
        [ -n "$C" ] && "$C" --global-config "$1/.config/coderv2" port-forward "$2" \
          --tcp 127.0.0.11:443:18443 --tcp 127.0.0.12:443:18444
        sleep 5
      done' _ "$HOME" "$HQ" >/tmp/hq-forward.log 2>&1 </dev/null &
  fi
fi
exit 0
