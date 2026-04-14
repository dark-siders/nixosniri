import QtQuick
import Quickshell
import Quickshell.Services.Niri

Text {
    id: langModule
    
    // Получаем имя текущей раскладки из сервиса Niri
    // Обычно Niri возвращает что-то вроде "English (US)" или "Russian"
    readonly property string currentLayout: Niri.keyboardLayouts.current ? Niri.keyboardLayouts.current.name : ""

    // Логика форматирования (аналог format-en и format-ru)
    function getShortName(name) {
        if (name.toLowerCase().includes("english")) return "EN"
        if (name.toLowerCase().includes("russian")) return "RU"
        return name // Если будет другая раскладка, покажет её имя
    }

    text: getShortName(currentLayout)
    
    // Твои цвета Gruvbox
    color: "#d3869b" // Розовый/Фиолетовый (Gruvbox Purple) — отлично подходит для раскладки
    font.family: "JetBrainsMono Nerd Font"
    font.pixelSize: 14
    font.weight: Font.Bold

    // Плавная анимация при смене языка
    Behavior on text {
        SequentialAnimation {
            NumberAnimation { target: langModule; property: "opacity"; to: 0; duration: 50 }
            PropertyAction { target: langModule; property: "opacity"; value: 0 }
            NumberAnimation { target: langModule; property: "opacity"; to: 1; duration: 100 }
        }
    }
}

