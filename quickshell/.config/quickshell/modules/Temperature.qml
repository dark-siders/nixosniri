import QtQuick
import Quickshell
import Quickshell.Io

Row {
    id: root
    spacing: 5

    property int temp: 0
    property int criticalThreshold: 80

    // Читаем значение из hwmon
    Process {
        id: tempReader
        command: ["cat", "/sys/class/hwmon/hwmon2/temp1_input"]
        running: true
        interval: 2000 // Обновление каждые 2 секунды
        
        onStdoutReceived: {
            // Значение в hwmon обычно в миллиградусах (например, 55000), делим на 1000
            root.temp = parseInt(stdout.trim()) / 1000
        }
    }

    // Логика выбора иконки (аналог format-icons)
    function getIcon() {
        if (temp < 45) return "" // Холодно
        if (temp < 75) return "" // Норма
        return ""               // Жарко
    }

    Text {
        text: root.temp + "°C " + getIcon()
        
        // Цвет меняется на красный, если превышен порог
        color: root.temp >= root.criticalThreshold 
               ? "#fb4934" // Gruvbox Red (Critical)
               : "#fe8019" // Gruvbox Orange (Normal)
               
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 14
        
        // Плавное изменение цвета
        Behavior on color { ColorAnimation { duration: 200 } }
    }
}

