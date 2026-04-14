import QtQuick
import QtQuick.Layouts
import Quickshell

Row {
    spacing: 6
    // Здесь ваша логика с Process и Repeater
    Repeater {
        model: [1, 2, 3, 4, 5]
        Rectangle {
            width: 26; height: 26
            color: activeWorkspaceId === modelData ? "#3c3836" : "transparent"
            // ... остальной код
        }
    }
}
