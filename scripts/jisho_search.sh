#!/usr/bin/env bash

query=$(rofi -dmenu -p "Jisho:")
[ -z "$query" ] && exit 0

json=$(curl -s "https://jisho.org/api/v1/search/words" --url-query "keyword=$query")

count=$(echo "$json" | jq '.data | length' 2>/dev/null)
count=${count:-0}

if [ "$count" -eq 0 ]; then
    notify-send -u normal -t 0 -a "Jisho" "Jisho: $query" "No se encontraron resultados."
    exit 0
fi

body=$(echo "$json" | jq -r '
  .data[:3][] |
  ( [.japanese[] |
      if .word and .reading then "\(.word)【\(.reading)】"
      elif .reading then .reading
      else empty end
    ] | join(" / ") ) as $words |
  ( [
      if .is_common then "common" else empty end,
      ( .jlpt[]? | sub("jlpt-"; "") | ascii_upcase )
    ] | join(", ") ) as $tags |
  "<b>\($words)</b>" +
  (if $tags != "" then "  [\($tags)]" else "" end) + "\n" +
  ( [ .senses | to_entries[] |
      "  \(.key + 1). \(.value.english_definitions | join(", "))" +
      (if (.value.parts_of_speech | length) > 0
        then "\n     <i>(\(.value.parts_of_speech | join(", ")))</i>"
        else "" end) +
      (if (.value.tags | length) > 0
        then "\n     🏷️ \(.value.tags | join(", "))"
        else "" end) +
      (if (.value.info | length) > 0
        then "\n     ℹ️ \(.value.info | join("; "))"
        else "" end) +
      (if (.value.restrictions | length) > 0
        then "\n     ⚠️ solo para: \(.value.restrictions | join(", "))"
        else "" end)
    ] | join("\n") ) +
  "\n"
')

if [ -z "$body" ]; then
    notify-send -u normal -t 0 -a "Jisho" "Jisho: $query" "Error al procesar la respuesta."
    exit 0
fi

notify-send -u normal -t 0 -a "Jisho" -i "accessories-dictionary" "Jisho: $query" "$body"
