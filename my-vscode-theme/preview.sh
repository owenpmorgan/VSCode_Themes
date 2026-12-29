#!/bin/zsh
# Opens a VS Code "Extension Development Host" window with this theme loaded.
# Same as pressing F5, but needs no launch.json / debugger.
# Then: Cmd+K Cmd+T -> "Retro VHDL". Saving the theme JSON updates the window live.
# (Changes to package.json or syntaxes/ need the window closed and this re-run.)
DIR="${0:A:h}"
code --new-window --extensionDevelopmentPath="$DIR" "$DIR/samples"
