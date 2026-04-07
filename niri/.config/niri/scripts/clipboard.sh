#!/bin/bash

HISTORY_FILE="$HOME/.cache/clipboard_history"

# Добавляем текущий буфер в историю, если он новый
CURRENT=$(wl-paste)
if ! grep -Fxq "$CURRENT" "$HISTORY_FILE"; then
    echo "$CURRENT" >> "$HISTORY_FILE"
fi

# Показываем меню с историей и выбираем элемент
CHOICE=$(tac "$HISTORY_FILE" | rofi -dmenu --prompt "Clipboard History")

# Если выбрали, копируем в буфер обмена
if [ -n "$CHOICE" ]; then
    echo -n "$CHOICE" | wl-copy
fi

