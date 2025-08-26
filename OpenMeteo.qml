import QtQuick
import QtQuick.Controls.Basic

Label {
    id: attribution

    anchors {
        right: parent.right
        bottom: parent.bottom
    }

    text: "<a href=\"https://open-meteo.com/\">Weather data by Open-Meteo.com</a>"
    //Quand on clique dessus, le lien s’ouvre dans le navigateur web du système.
    onLinkActivated: link => Qt.openUrlExternally(link)
}
