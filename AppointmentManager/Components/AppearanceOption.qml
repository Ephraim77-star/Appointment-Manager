import QtQuick
import Theme 1.0

Rectangle {
    id: option
    property string label: ""
    property bool active: false
    signal clicked

    width: 140
    height: 56
    radius: Theme.radiusCard
    color: Theme.cardBackground
    border.color: active ? Theme.primaryColor : Theme.borderColor
    border.width: active ? 2 : 1

    Text {
        anchors.centerIn: parent
        text: option.label
        font.pixelSize: Theme.fontSizeBody
        font.bold: true
        color: active ? Theme.primaryColor : Theme.textPrimary
    }

    MouseArea {
        anchors.fill: parent
        onClicked: option.clicked()
    }
}
