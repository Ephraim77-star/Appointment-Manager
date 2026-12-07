import QtQuick
import Theme 1.0

Rectangle {
    id: pill
    property string text: ""
    property bool active: false
    signal clicked

    width: label.implicitWidth + 28
    height: 34
    radius: Theme.radiusPill
    color: active ? Theme.primaryColor : Theme.cardBackground
    border.color: active ? Theme.primaryColor : Theme.borderColor
    border.width: 1

    Text {
        id: label
        anchors.centerIn: parent
        text: pill.text
        font.pixelSize: Theme.fontSizeBody
        font.bold: pill.active
        color: pill.active ? Theme.textOnPrimary : Theme.textSecondary
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: pill.clicked()
    }

    // Subtle hover feedback on inactive pills only
    Rectangle {
        anchors.fill: parent
        radius: parent.radius
        color: Theme.primaryColorLight
        opacity: (!pill.active && mouseArea.containsMouse) ? 1 : 0
        z: -1

        Behavior on opacity { NumberAnimation { duration: 100 } }
    }

    Behavior on color { ColorAnimation { duration: 120 } }
    Behavior on border.color { ColorAnimation { duration: 120 } }
}
