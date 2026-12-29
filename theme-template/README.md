# Theme template

A complete dark VS Code colour theme to start new themes from. It sets about 400 window
colours, semantic colours for Python, C and VHDL names, and about 750 syntax scopes. Every
colour is one of about 40 palette colours listed at the top of the theme file.

It starts out looking like Owen Oceanic, simplified to that palette.

## Make a new theme

```sh
cd _themes/theme-template
./new-theme.sh "Forest Night"
```

This creates `_themes/forest-night/` with the theme named **Forest Night** everywhere. (You can also
copy the folder by hand and change the names listed under *Renaming*.)

## Recolour it

1. Open the new folder in VS Code and press **F5** (or run `./preview.sh`). In the preview window,
   press **Cmd+K Cmd+T** and pick your theme.
2. Open `themes/<Name>.json`. The **PALETTE** table at the top lists each colour, its hex and
   what it is used for.
3. For each colour you want to change: **Cmd+Option+F**, find the palette hex (e.g. `#052529`),
   replace it with your colour, **Replace All**. Versions of that colour with an alpha added
   (`#0525299e`) change with it, and so does the table. Save: the preview updates live.

Rules: use lowercase 6-digit hex, and keep all palette colours different from each other. Two
palette entries with the same hex can't be separated again by find & replace.

The window palette (`bg-*`, `fg-*`, `accent`, status colours) is used only for the window, plus
`error`/`warning`/`success`/`accent` in the code. The code palette is used only for code, except
that bracket colours and terminal colours borrow from it.

To fine-tune a single key, edit that line directly. It then no longer follows the palette.

## Layout

```
theme-template/
├── package.json             # Extension manifest (name, version, theme path)
├── themes/My-Theme.json     # THE THEME: palette table + colors / semanticTokenColors / tokenColors
├── .vscode/launch.json      # F5 -> opens a preview window with the theme loaded
├── preview.sh               # Same as F5, from the terminal
├── new-theme.sh             # Copies this template to a new, renamed theme folder
├── samples/                 # Files that open in the preview window
├── .vscodeignore            # Files left out of the .vsix
└── LICENSE
```

## Where the colours are set

All in `themes/My-Theme.json`, in three sections:

1. `"colors"`: the VS Code window. Full list:
   https://code.visualstudio.com/api/references/theme-color
   Below the active keys is a commented-out list of every other key, already mapped to the
   palette. Uncomment one to take control of it.
2. `"semanticTokenColors"`: names coloured by language servers (Pylance, C/C++, VHDL LS).
   These win over section 3. `"x:vhdl"` entries apply to VHDL only.
3. `"tokenColors"`: everything else, one rule per group of TextMate scopes.

To see which rule colours a word: **Developer: Inspect Editor Tokens and Scopes** in the preview
window.

## Light themes

The template is dark. For a light theme, set `"type": "light"` in the theme JSON and
`"uiTheme": "vs"` in `package.json`, then recolour the palette with light backgrounds and dark
text. `shadow` and `white` are only used with alpha and can stay as they are.

## Build and install

```sh
npx @vscode/vsce package --allow-missing-repository
code --install-extension my-theme-0.0.1.vsix
```

Increase `version` in `package.json` each time you rebuild.

## Renaming

Change `name`, `displayName` and the theme `label` in `package.json`, and `"name"` in the theme
JSON. If you rename the theme JSON file, also change `path` in `package.json`.
