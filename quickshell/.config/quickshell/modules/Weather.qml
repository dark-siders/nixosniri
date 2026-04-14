import QtQuick
import Quickshell
import Quickshell.Io

Row {
    id: root
    spacing: 5
    
    property string weatherData: "Загрузка..."

    // Процесс для запуска твоего скрипта погоды
    Process {
        id: weatherScript
        // Путь к твоему скрипту
        command: ["/home/darkside/.config/niri/scripts/weather.sh"]
        
        running: true
        interval: 600000 // 10 минут (в твоем конфиге interval: 10, в Waybar это обычно секунды, но для погоды лучше 10 мин)
        
        // Если тебе нужно именно 10 секунд, как в конфиге:
        // interval: 10000 

        onStdoutReceived: {
            // Убираем лишние пробелы и переносы строк
            root.weatherData = stdout.trim()
        }
    }

    Text {
        // Добавляем пробел перед выводом, как в твоем формате " {}"
        text: " " + root.weatherData
        color: "#a89984" // Gruvbox Gray (спокойный цвет для погоды)
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 14
        
        // Можно добавить индикатор обновления (опционально)
        opacity: weatherScript.running ? 1.0 : 0.5
    }
    
    // По клику можно принудительно обновить погоду
    MouseArea {
        anchors.fill: parent
        onClicked: weatherScript.start()
    }
}

