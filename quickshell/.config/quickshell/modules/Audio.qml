import QtQuick
import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Io

MouseArea {
    id: root
    width: content.width + 10
    height: 30
    
    // Получаем стандартное устройство вывода (колонки/наушники)
    property var sink: Pipewire.defaultSink
    // Получаем стандартное устройство ввода (микрофон)
    property var source: Pipewire.defaultSource

    Row {
        id: content
        anchors.centerIn: parent
        spacing: 8

        // --- Секция Вывода (Динамики) ---
        Text {
            property int vol: sink ? Math.round(sink.volume * 100) : 0
            property bool muted: sink ? sink.muted : true
            
            text: {
                if (muted) return ""
                
                let icon = ""
                if (vol < 30) icon = ""
                else if (vol < 70) icon = ""
                
                // Проверка на наушники (если в имени устройства есть headphone)
                if (sink && sink.name.toLowerCase().includes("headphone")) icon = ""
                
                return vol + "% " + icon
            }
            
            color: muted ? "#928374" : "#83a598" // Серый если мут, синий Gruvbox если ок
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 14
        }

        // --- Секция Ввода (Микрофон) ---
        Text {
            property int vol: source ? Math.round(source.volume * 100) : 0
            property bool muted: source ? source.muted : true
            
            text: muted ? "" : vol + "% "
            color: muted ? "#fb4934" : "#ebdbb2" // Красный если выключен, светлый если включен
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 14
        }
    }

    // Управление
    onClicked: (mouse) => {
        if (mouse.button === Qt.LeftButton) {
            // Твой on-click из конфига
            pavu.command = ["pavucontrol"]
            pavu.start()
        }
    }

    // Бонус: регулировка громкости колесиком (как в Waybar)
    onWheel: (wheel) => {
        if (!sink) return
        let step = 0.05
        if (wheel.angleDelta.y > 0) {
            sink.volume = Math.min(1.0, sink.volume + step)
        } else {
            sink.volume = Math.max(0.0, sink.volume - step)
        }
    }

    Process { id: pavu }
}

