import QtQuick
import QtQuick.Controls
import Theme 1.0

Button {
    id: control
    property color backgroundColor: Theme.primaryColorLight
    property color textColor: Theme.primaryColorDark

    implicitHeight: 46

    background: Rectangle {
        radius: Theme.radiusCard
        color: control.pressed ? Qt.darker(control.backgroundColor, 1.1) : control.backgroundColor
        border.color: control.backgroundColor === "transparent" ? Theme.borderColor : "transparent"
        border.width: control.backgroundColor === "transparent" ? 1 : 0

        Behavior on color { ColorAnimation { duration: 100 } }
    }

    contentItem: Text {
        text: control.text
        color: control.textColor
        font.bold: true
        font.pixelSize: Theme.fontSizeBody
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}