#!/bin/sh
set -e
cd "$(dirname "$0")"

mkdir -p "$HOME/.config/alacritty"
cp ./.tmux.conf "$HOME"
cp ./shell/.zshrc "$HOME"
cp ./alacritty.toml "$HOME/.config/alacritty/"
cp -r ./shell/fish "$HOME/.config/"
