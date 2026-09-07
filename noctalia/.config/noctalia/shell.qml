import QtQuick
import QtQuick.Layouts
import Quickshell
import Noctalia

PanelWindow {
    id: panel
    anchors { top: true; left: true; right: true }
    height: 38
    color: "transparent" // Весь бар прозрачный, видны только пилюли

    // Настройка эксклюзивной зоны, чтобы окна не залезали под бар
    WlrLayershell.layer: WlrLayershell.Top
    WlrLayershell.namespace: "noctalia-bar"

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        spacing: 8

        // Левая часть: Воркспэйсы
        Workspaces { }

        // Распорка (пружина)
        Item { Layout.fillWidth: true }

        // Центральная часть: Часы
        Clock { }

        // Распорка
        Item { Layout.fillWidth: true }

        // Правая часть: Система
        Row {
            spacing: 8
            Language { }
            // Сюда можно будет добавить Battery {} или Tray {}
        }
    }
}
