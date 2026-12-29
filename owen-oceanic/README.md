# Owen Oceanic

A dark teal / ocean colour theme. This is the source of the **Owen-Oceanic** theme that is
installed in VS Code at `~/.vscode/extensions/owen.owen-oceanic-0.0.1/`.

## Layout

```
owen-oceanic/
├── package.json               # Extension manifest (name, version, theme path)
├── themes/Owen-Oceanic.json   # THE THEME: "colors" (window) + "tokenColors" (syntax)
├── .vscode/launch.json        # F5 -> opens a preview window with the theme loaded
├── preview.sh                 # Same as F5, from the terminal
├── samples/                   # Files that open in the preview window
├── .vscodeignore              # Files left out of the .vsix
└── LICENSE
```

## Where the colours are set

All in `themes/Owen-Oceanic.json`, in three sections:

1. `"colors"`: the VS Code window (activity bar, sidebar, tabs, status bar, editor background,
   bracket pair colours, indent guides...). Full list:
   https://code.visualstudio.com/api/references/theme-color
   Below the active keys is a commented-out list of every other key, with VS Code's current value.
   Uncomment one to take control of it.
2. `"semanticTokenColors"`: names coloured by language servers (Pylance, C/C++, VHDL LS).
   These win over section 3. `"x:vhdl"` entries apply to VHDL only.
3. `"tokenColors"`: everything else, one rule per group of TextMate scopes.

`"semanticHighlighting": true` is set, so semantic colours are used whatever the
`editor.semanticHighlighting.enabled` setting is on a given computer (unless it is set to `false`).

### What a theme cannot control

Font, font size, ligatures and zoom (user settings); which extension supplies the grammar for a
language; `workbench.colorCustomizations` / `editor.tokenColorCustomizations` in a computer's
settings, which override the theme; and title bar colours when the native title bar is used.

## Preview while editing

1. Open this folder in VS Code (`code .`), or run `./preview.sh`.
2. Press **F5**. An *Extension Development Host* window opens on `samples/`.
3. In that window, press **Cmd+K Cmd+T** and pick **Owen-Oceanic**.
4. Edit `themes/Owen-Oceanic.json` and save. The preview window updates live.

To find which scope a piece of code uses: in the preview window, run
**Developer: Inspect Editor Tokens and Scopes** from the Command Palette and click on the code.

## Build a .vsix

```sh
npx @vscode/vsce package --allow-missing-repository
```

This produces `owen-oceanic-0.0.2.vsix`. Install it with:

```sh
code --install-extension owen-oceanic-0.0.2.vsix
```

Increase `version` in `package.json` each time you rebuild. Installing it replaces the copy
already in `~/.vscode/extensions/`, because the `publisher.name` (`owen.owen-oceanic`) is the same.
