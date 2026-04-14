import QtQuick
import Quickshell
import Quickshell.Services.Niri

Text {
    id: windowTitle
    
    // Подписываемся на заголовок активного окна из сервиса Niri
    // Если окон нет, выводим пустую строку или дефолтный текст
    text: Niri.activeWindow ? Niri.activeWindow.title : ""
    
    // Твои цвета Gruvbox
    color: "#ebdbb2" 
    font.family: "JetBrainsMono Nerd Font"
    font.pixelSize: 14
    
    // Эффект плавного появления текста при смене окна
    Behavior on text {
        SequentialAnimation {
            NumberAnimation { target: windowTitle; property: "opacity"; to: 0; duration: 100 }
            PropertyAction { target: windowTitle; property: "opacity"; value: 0 }
            NumberAnimation { target: windowTitle; property: "opacity"; to: 1; duration: 150 }
        }
    }
}

