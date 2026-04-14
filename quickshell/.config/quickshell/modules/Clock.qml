import QtQuick
import Quickshell

Text {
    id: clockDisplay
    // Используем свойства из главного файла через id бара или передаем свои
    color: "#fbf1c7" 
    font.family: "JetBrainsMono Nerd Font"
    font.pixelSize: 14
    text: new Date().toLocaleTimeString(Qt.locale("ru_RU"), "HH:mm")

    Timer {
        interval: 1000; running: true; repeat: true
        onTriggered: clockDisplay.text = new Date().toLocaleTimeString(Qt.locale("ru_RU"), "HH:mm")
    }
}
