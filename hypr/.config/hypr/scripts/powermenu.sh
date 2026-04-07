#!/bin/bash

# Отображаем меню для выбора действия

selected_option=$(echo -e " PowerOff\n Lock\n  Restart\n Logoff" | wofi -dmenu -p "Выберите действие:") 


# Выполняем соответствующее действие в зависимости от выбора
case "$selected_option" in
    " PowerOff")
        systemctl poweroff
        ;;
    "Lock")
         
        ;;
    "  Restart")
        systemctl reboot
        ;;
    " Logoff")
        hyprctl dispatch exit
        
        ;;
    *)
        echo "Некорректный выбор"
        ;;
esac

exit 0

