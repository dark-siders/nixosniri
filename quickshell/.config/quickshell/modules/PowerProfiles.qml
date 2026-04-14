import QtQuick
import Quickshell
import Quickshell.Io

MouseArea {
    id: root
    width: 24
    height: 24
    
    property string currentProfile: "balanced"

    // Чтение текущего профиля
    Process {
        id: profileReader
        command: ["powerprofilesctl", "get"]
        running: true
        interval: 5000 // Обновляем раз в 5 секунд
        onStdoutReceived: {
            root.currentProfile = stdout.trim()
        }
    }

    // Логика иконок из твоего конфига
    function getIcon() {
        if (currentProfile === "performance") return ""
        if (currentProfile === "power-saver") return ""
        return "" // balanced / default
    }

    // Цвет в стиле Gruvbox
    function getProfileColor() {
        if (currentProfile === "performance") return "#fb4934" // Red
        if (currentProfile === "power-saver") return "#b8bb26" // Green
        return "#fabd2f" // Yellow (Balanced)
    }

    Text {
        anchors.centerIn: parent
        text: getIcon()
        color: getProfileColor()
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 16
    }

    // Бонус: переключение профиля по клику (цикличное)
    onClicked: {
        let nextProfile = "balanced"
        if (currentProfile === "balanced") nextProfile = "performance"
        else if (currentProfile === "performance") nextProfile = "power-saver"
        else nextProfile = "balanced"
        
        profileSetter.command = ["powerprofilesctl", "set", nextProfile]
        profileSetter.start()
        root.currentProfile = nextProfile // Мгновенное обновление иконки
    }

    Process { id: profileSetter }
}

