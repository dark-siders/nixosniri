import QtQuick
import Quickshell
import Quickshell.Io

Row {
    id: root
    spacing: 5

    property string cpuUsage: "0"

    // Процесс для получения загрузки процессора
    Process {
        id: cpuProcess
        // Короткий скрипт на awk для вычисления % загрузки
        command: ["bash", "-c", "top -bn1 | grep \"Cpu(s)\" | sed \"s/.*, *\\([0-9.]*\\)%* id.*/\\1/\" | awk '{print 100 - $1}'"]
        running: true
        interval: 2000 // Обновлять каждые 2 секунды (как в Waybar)
        
        onStdoutReceived: {
            root.cpuUsage = stdout.trim()
        }
    }

    Text {
        text: root.cpuUsage + "% "
        color: "#fabd2f" // Желтый Gruvbox (типичный для CPU)
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 14
    }
}

