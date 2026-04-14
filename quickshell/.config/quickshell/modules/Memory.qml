import QtQuick
import Quickshell
import Quickshell.Io

Row {
    id: root
    spacing: 5

    property string memUsage: "0"

    Process {
        id: memProcess
        // Скрипт берет данные из free и вычисляет процент
        command: ["bash", "-c", "free | grep Mem | awk '{print int($3/$2 * 100)}'"]
        running: true
        interval: 3000 // Обновляем каждые 3 секунды
        
        onStdoutReceived: {
            root.memUsage = stdout.trim()
        }
    }

    Text {
        text: " " + root.memUsage + "%"
        color: "#83a598" // Синий/голубой Gruvbox (Blue)
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 14
    }
}

