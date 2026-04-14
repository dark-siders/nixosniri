import QtQuick
import Quickshell
import Quickshell.Io

Row {
    spacing: 10

    // Компонент для отдельного индикатора
    component KeyIndicator : Row {
        property string name: ""
        property bool locked: false
        spacing: 5
        
        Text {
            text: name
            color: "#ebdbb2" // Gruvbox Light
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 14
        }
        
        Text {
            text: locked ? "" : ""
            color: locked ? "#fb4934" : "#b8bb26" // Красный если нажат, зеленый если нет
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 14
        }
    }

    // В Quickshell мы можем использовать Process для получения состояния через 'xset' или 'brightnessctl'
    // Но самый чистый путь в Wayland — это проверка через sysfs или стороннюю утилиту
    
    Process {
        id: kbdState
        command: ["bash", "-c", "brightnessctl --device='input3::capslock' get"] // Пример для CapsLock
        running: true
        interval: 500 // Обновляем раз в полсекунды
        
        onStdoutReceived: {
            capsLocked = (stdout.trim() === "1")
        }
    }

    property bool capsLocked: false
    property bool numLocked: false

    KeyIndicator { name: "Caps"; locked: capsLocked }
    KeyIndicator { name: "Num";  locked: numLocked }
}

