# My VSCode Theme

A custom dark colour theme with every common TextMate token scope and semantic token type laid out so you can edit each one, plus a VHDL-specific section.

## Layout

```
my-vscode-theme/
├── package.json                      # Extension manifest (name, version, theme path)
├── themes/my-theme-color-theme.json  # THE THEME: workbench colours + token colours
├── .vscode/launch.json               # F5 -> opens a preview window with the theme loaded
├── samples/                          # Files that open in the preview window
├── .vscodeignore                     # Files left out of the .vsix
└── LICENSE
```

## Preview while editing

1. Open this folder in VS Code (`code .`).
2. Press **F5**. An *Extension Development Host* window opens on `samples/`.
3. In that window, press **Cmd+K Cmd+T** and pick **My Theme**.
4. Edit `themes/my-theme-color-theme.json` and save. The preview window updates live.

To find which scope a piece of code uses: in the preview window, run
**Developer: Inspect Editor Tokens and Scopes** from the Command Palette and click on the code.
It shows the TextMate scopes, the semantic token type, and which rule in your theme coloured it.

### About the VHDL scopes

VS Code has no built-in VHDL grammar, so VHDL highlighting comes from whichever VHDL extension you
have installed (e.g. *VHDL* by puorc, *TerosHDL*, *VHDL LS*). Each one names its scopes slightly
differently. The `VHDL` section in the theme covers the common ones. Use the inspector to check
what your extension actually emits and adjust the scopes to match.
The preview window loads your normal extensions, so your VHDL extension works there too.

## Build a .vsix

```sh
npx @vscode/vsce package --allow-missing-repository
```

This produces `my-vscode-theme-0.0.1.vsix`. Install it with:

```sh
code --install-extension my-vscode-theme-0.0.1.vsix
```

You can also use **Extensions view → ⋯ → Install from VSIX…**.
Increase `version` in `package.json` each time you rebuild.

## Renaming

Change `name`, `displayName`, `publisher` and the theme `label` in `package.json`. If you rename the
theme JSON file, also change `name` inside it and `path` in `package.json`.
