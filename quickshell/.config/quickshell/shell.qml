import QtQuick
import QtQuick.Layouts
import Quickshell
import "./modules" as Modules //подключаем папку с модулями

PanelWindow {
    id: bar
    // ... ваши цвета и настройки окна ...

    RowLayout {
        anchors.fill: parent
        
        // Просто вызываем модули по именам их файлов
        Workspaces { 
            // Можно передавать параметры прямо сюда
        }

        Item { Layout.fillWidth: true }

        Clock { }

        Item { Layout.fillWidth: true }
        
        // Допустим, вы создали Volume.qml
        // Volume { } 
    }
}
