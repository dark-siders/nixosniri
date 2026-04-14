import QtQuick
import Quickshell
import Quickshell.Io

Row {
    id: root
    spacing: 5

    property int brightness: 0

    Process {
        id: brightnessReader
        // Получаем текущую яркость в процентах
        command: ["bash", "-c", "brightnessctl -m | cut -d, -f4 | tr -d '%'"]
        running: true
        interval: 500 // Обновляем дважды в секунду для отзывчивости
        
        onStdoutReceived: {
            root.brightness = parseInt(stdout.trim())
        }
    }

    // Логика иконок из твоего Waybar
    function getIcon() {
        if (brightness < 20) return "🌑"
        if (brightness < 40) return "🌘"
        if (brightness < 60) return "🌗"
        if (brightness < 80) return "🌖"
        return "🌕"
    }

    Text {
        text: root.brightness + "% " + getIcon()
        color: "#b8bb26" // Gruvbox Green (или #d79921 Yellow)
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 14
    }

    // Добавим управление колесиком мыши (бонус Quickshell)
    MouseArea {
        anchors.fill: parent
        onWheel: (wheel) => {
            if (wheel.angleDelta.y > 0) {
                brightnessChange.command = ["brightnessctl", "set", "+5%"]
            } else {
                brightnessChange.command = ["brightnessctl", "set", "5%-"]
            }
            brightnessChange.start()
        }
    }

    Process { id: brightnessChange }
}

