import QtQuick
import Quickshell
import Quickshell.Io

MouseArea {
    id: root
    width: 24
    height: 24
    
    property bool active: false

    // Текст с иконкой
    Text {
        anchors.centerIn: parent
        text: root.active ? "" : ""
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 16
        color: root.active ? "#fb4934" : "#928374" // Красный если активен, серый если выключен
    }

    // Процесс, который будет держать систему бодрой
    Process {
        id: inhibitor
        command: ["wayland-idle-inhibitor.py"] // Или любая другая утилита-ингибитор
        running: root.active
    }

    // Переключение по клику
    onClicked: active = !active
}

