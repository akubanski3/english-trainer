#!/bin/bash
cd "$(dirname "$0")" || exit 1

if [ ! -d "testy" ]; then
    zenity --error --title="Błąd" --text="Nie znaleziono folderu 'testy' obok skryptu!" 2>/dev/null
    exit 1
fi

COUNT=$(python3 -c '
import glob, json

files = sorted(
    f.replace("\\", "/")
    for f in glob.glob("testy/**/*.json", recursive=True)
    if not f.endswith("tree.json")
)

with open("testy/tree.json", "w", encoding="utf-8") as out:
    json.dump(files, out, indent=2, ensure_ascii=False)

print(len(files))
')

if [ $? -eq 0 ]; then
    zenity --info --title="Nauczyciel angielskiego" \
        --text="Zaktualizowano listę testów (testy/tree.json).\n\nZnaleziono plików z testami: $COUNT" 2>/dev/null
else
    zenity --error --title="Błąd" \
        --text="Wystąpił błąd podczas generowania pliku testy/tree.json." 2>/dev/null
fi
