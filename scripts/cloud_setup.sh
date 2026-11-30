#!/bin/bash
# Paste this into your claude.ai cloud environment's setup script (README, Cloud setup). Set REPO first.
# Uses the session's checkout when the repo is in the project's repositories; otherwise clones it (public copy).
REPO="<your-github-user>/claude-global"
name=${REPO#*/}; dest="$HOME/claude-global"
rm -rf "$dest"
if [ -d "$name/.git" ]; then cp -r "$name" "$dest"
else git clone -q --depth 1 "https://github.com/$REPO.git" "$dest" 2>/dev/null; fi
[ -f "$dest/scripts/cloud_install.sh" ] && bash "$dest/scripts/cloud_install.sh"
exit 0
