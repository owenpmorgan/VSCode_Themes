#!/bin/zsh
# Makes a new theme from this template, next to it in _themes.
#   ./new-theme.sh "Forest Night"
# creates ../forest-night/ with themes/Forest-Night.json, named "Forest Night"
# everywhere (package.json, theme label, preview window). Then recolour the
# palette at the top of the theme JSON (see README).
set -e
if [[ -z "$1" ]]; then echo 'usage: ./new-theme.sh "Theme Name"'; exit 1; fi
NAME="$1"
SLUG="${${NAME:l}// /-}"            # forest-night
FILE="${NAME// /-}"                  # Forest-Night
TPL="${0:A:h}"
DEST="${TPL:h}/$SLUG"
if [[ -e "$DEST" ]]; then echo "already exists: $DEST"; exit 1; fi

rsync -a --exclude new-theme.sh --exclude .DS_Store "$TPL/" "$DEST/"
mv "$DEST/themes/My-Theme.json" "$DEST/themes/$FILE.json"
sed -i '' -e "s/\"my-theme\"/\"$SLUG\"/" -e "s/My-Theme.json/$FILE.json/" \
          -e "s/My Theme/$NAME/g" "$DEST/package.json"
sed -i '' -e "s/\"name\": \"My Theme\"/\"name\": \"$NAME\"/" \
          -e "s/THEME TEMPLATE (dark)/${NAME:u} (dark)/" "$DEST/themes/$FILE.json"
sed -i '' "s/My Theme/$NAME/g" "$DEST/.vscode/launch.json" "$DEST/preview.sh"
sed -i '' -e "s/^# Theme template.*/# $NAME/" -e "s/My-Theme.json/$FILE.json/g" \
          -e "s/my-theme-/$SLUG-/g" -e "s/My Theme/$NAME/g" "$DEST/README.md"
echo "Created $DEST"
echo "Next: open it (code \"$DEST\"), press F5, and recolour the palette in themes/$FILE.json"
