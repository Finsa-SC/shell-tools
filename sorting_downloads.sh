#!/usr/bin/env bash

main() {
  shopt -s nullglob

  for file in "$HOME"/Downloads/*; do
    [[ -f "$file" ]] || continue
    name=${file,,}

    case "$name" in
      *.mp4|*.mkv|*.avi|*.mov|*.webm|*.wmv|*.flv)
        mv -- "$file" "$HOME/Videos/"
        ;;
      *.jpg|*.jpeg|*.png|*.webp|*.avif|*.heic|*.gif|*.tiff|*.bmp|*.svg)
        mv -- "$file" "$HOME/Pictures/"
        ;;
      *.pdf|*.doc|*.docx|*.odt|*.rtf|*.txt|*.md|*.csv|*.xls|*.xlsx|*.ods|*.ppt|*.pptx|*.odp)
        mv -- "$file" "$HOME/Documents/"
        ;;
    esac
  done
}

main
