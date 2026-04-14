import QtQuick
import Quickshell

Text {
    id: clockDisplay
    color: "#fbf1c7"
    font.family: "JetBrainsMono Nerd Font"
    font.pixelSize: 14
    
    // Функция для получения времени
    function updateTime() {
        return new Date().toLocaleTimeString(Qt.locale("ru_RU"), "HH:mm")
    }

    text: updateTime() // Начальное значение

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: clockDisplay.text = updateTime()
    }
}
