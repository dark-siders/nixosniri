import QtQuick
import Quickshell
import Quickshell.Io

MouseArea {
    id: root
    width: 30
    height: 30
    
    // Иконка из твоего конфига Waybar
    Text {
        anchors.centerIn: parent
        text: ""
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 18
        color: "#fb4934" // Красный Gruvbox (идеально для кнопки выключения)
        
        // Эффект при наведении (опционально, для красоты)
        opacity: root.containsMouse ? 0.8 : 1.0
    }

    // Процесс для запуска скрипта
    Process {
        id: powerScript
        // Используем полный путь из твоего конфига
        command: ["/home/darkside/.config/niri/scripts/powermenu.sh"] 
    }

    // Запуск по клику
    onClicked: powerScript.start()
    
    // Включаем отслеживание мыши для эффекта наведения
    hoverEnabled: true
}

