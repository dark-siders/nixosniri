import QtQuick
import Quickshell
import Quickshell.Services.UPower

Row {
    id: root
    spacing: 5

    // Выбираем основную батарею (обычно первая в списке)
    property var device: UPower.devices.length > 0 ? UPower.devices[0] : null
    
    // Если у тебя две батареи (как в конфиге bat2), можно создать второй экземпляр модуля
    // и передать туда UPower.devices[1]
    
    // Проценты
    property int percentage: device ? Math.round(device.percentage) : 0
    
    // Иконки из твоего конфига Waybar
    function getIcon() {
        if (!device) return ""
        if (device.state === UPowerDevice.Charging) return ""
        if (device.state === UPowerDevice.FullyCharged || device.state === UPowerDevice.PendingCharge) return ""
        
        if (percentage < 20) return ""
        if (percentage < 40) return ""
        if (percentage < 60) return ""
        if (percentage < 80) return ""
        return ""
    }

    // Цвет в зависимости от состояния (Gruvbox)
    function getStatusColor() {
        if (!device) return "#928374"
        if (device.state === UPowerDevice.Charging) return "#b8bb26" // Green
        if (percentage <= 15) return "#fb4934" // Critical Red
        if (percentage <= 30) return "#fabd2f" // Warning Yellow
        return "#ebdbb2" // Default Light
    }

    Text {
        text: root.percentage + "% " + getIcon()
        color: getStatusColor()
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 14
        
        // Плавная анимация смены цвета
        Behavior on color { ColorAnimation { duration: 300 } }
    }
}

