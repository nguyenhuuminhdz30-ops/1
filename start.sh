#!/bin/bash

apt update -y
apt install tmate -y

echo "===== CREATE PERSIST TMATE ====="
tmate -S /tmp/tmate.sock new-session -d
tmate -S /tmp/tmate.sock wait tmate-ready

echo "TMATE SSH:"
tmate -S /tmp/tmate.sock display -p '#{tmate_ssh}'
echo "TMATE WEB:"
tmate -S /tmp/tmate.sock display -p '#{tmate_web}'

tail -f /dev/null
