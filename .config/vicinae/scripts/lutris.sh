#!/bin/bash
find ~/.local/share/applications -name "net.lutris*.desktop" | \
vicinae dmenu -p "Pick a Lutris game..." --no-metadata --no-footer --no-section

