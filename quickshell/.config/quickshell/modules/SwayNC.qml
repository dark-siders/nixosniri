import QtQuick
import Quickshell
import Quickshell.Io

MouseArea {
    id: root
    width: 35
    height: 30
    acceptedButtons: Qt.LeftButton | Qt.RightButton // Слушаем оба клика

    property int count: 0
    property bool dnd: false
    property string altText: ""

    // Читаем JSON статус от swaync-client
    Process {
        id: swayncStatus
        command: ["swaync-client", "-swb"]
        running: true
        interval: 1000 // Обновляем раз в секунду
        
        onStdoutReceived: {
            try {
                let data = JSON.parse(stdout);
                root.count = data.count;
                root.dnd = data.dnd;
                root.altText = data.alt;
            } catch (e) {
                console.log("SwayNC JSON Error: " + e);
            }
        }
    }

    // Основной контейнер для иконки и точки
    Item {
        anchors.centerIn: parent
        width: 20
        height: 20

        Text {
            id: iconText
            anchors.centerIn: parent
            // Выбираем иконку: колокольчик или перечеркнутый (DND)
            text: root.dnd ? "" : ""
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 16
            color: "#ebdbb2" // Gruvbox Light
        }

        // Красная точка-индикатор (), если есть уведомления
        Text {
            text: ""
            font.pixelSize: 12
            color: "#fb4934" // Gruvbox Red
            visible: root.count > 0
            
            // Позиционируем точку чуть выше и правее иконки
            anchors.top: iconText.top
            anchors.right: iconText.right
            anchors.topMargin: -4
            anchors.rightMargin: -6
        }
    }

    // Обработка кликов как в твоем конфиге Waybar
    onClicked: (mouse) => {
        if (mouse.button === Qt.LeftButton) {
            // Левый клик: открыть/закрыть панель
            action.command = ["swaync-client", "-t", "-sw"]
        } else if (mouse.button === Qt.RightButton) {
            // Правый клик: включить/выключить DND
            action.command = ["swaync-client", "-d", "-sw"]
        }
        action.start()
    }

    Process { id: action }
}

