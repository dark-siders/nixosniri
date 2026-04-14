import QtQuick
import Quickshell
import Quickshell.Io

MouseArea {
    id: root
    width: textContainer.width + 10
    height: 30
    
    property string networkInfo: "Загрузка..."
    property bool isDisconnected: false

    Process {
        id: netReader
        // Скрипт проверяет тип подключения и выводит нужный формат
        command: ["bash", "-c", "
            CON=$(nmcli -t -f TYPE,NAME,STATE conn show --active | grep -E 'wireless|ethernet' | head -n1)
            if [ -z \"$CON\" ]; then
                echo \"DISCONNECTED\"
            else
                TYPE=$(echo $CON | cut -d: -f1)
                NAME=$(echo $CON | cut -d: -f2)
                if [ \"$TYPE\" = \"802-11-wireless\" ]; then
                    SIG=$(nmcli -f IN-USE,SIGNAL dev wifi | grep '*' | awk '{print $2}')
                    echo \"WIFI:$NAME ($SIG%)\"
                else
                    IP=$(ip -4 addr show scope global | grep inet | awk '{print $2}' | head -n1)
                    echo \"ETH:$IP\"
                fi
            fi
        "]
        running: true
        interval: 5000 // Обновляем каждые 5 секунд
        
        onStdoutReceived: {
            let res = stdout.trim()
            if (res === "DISCONNECTED") {
                networkInfo = "Disconnected ⚠"
                isDisconnected = true
            } else if (res.startsWith("WIFI:")) {
                networkInfo = res.replace("WIFI:", "") + " "
                isDisconnected = false
            } else if (res.startsWith("ETH:")) {
                networkInfo = res.replace("ETH:", "") + " "
                isDisconnected = false
            }
        }
    }

    Row {
        id: textContainer
        anchors.centerIn: parent
        spacing: 5
        
        Text {
            text: root.networkInfo
            color: root.isDisconnected ? "#fb4934" : "#b8bb26" // Красный если отключено, зеленый если ок
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 14
        }
    }

    // Бонус: клик открывает nmtui в терминале (или любое твое меню сети)
    onClicked: {
        spawn.command = ["foot", "nmtui"] // Замени foot на свой терминал
        spawn.start()
    }
    
    Process { id: spawn }
}

