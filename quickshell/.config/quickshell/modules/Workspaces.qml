// modules/Workspaces.qml
import QtQuick
import Quickshell
import Quickshell.Services.Niri // Импортируем сервис Niri

Item {
    id: root
    implicitWidth: row.width
    implicitHeight: 30

    // Создаем связь с сервисом Niri
    property var activeWorkspace: Niri.activeWorkspace
    
    Row {
        id: row
        spacing: 8
        Repeater {
            model: Niri.workspaces
            delegate: Rectangle {
                width: 12; height: 12
                radius: 6
                // Теперь activeWorkspaceId будет браться из сервиса
                color: modelData.id === (Niri.activeWorkspace ? Niri.activeWorkspace.id : -1) 
                       ? "#ebdbb2" // Gruvbox Light
                       : "#504945" // Gruvbox Gray
            }
        }
    }
}

