import QtQuick
import QtQuick.Controls
import Theme 1.0

TextField {
    id: control
    width: parent.width
    height: 46
    font.pixelSize: Theme.fontSizeBody
    color: Theme.textPrimary
    selectionColor: Theme.primaryColorLight
    selectedTextColor: Theme.textPrimary
    leftPadding: 14
    rightPadding: 14

    background: Rectangle {
        radius: 10
        color: Theme.cardBackground
        border.color: control.activeFocus ? Theme.primaryColor : Theme.borderColor
        border.width: control.activeFocus ? 1.5 : 1

        Behavior on border.color { ColorAnimation { duration: 120 } }
    }

    placeholderTextColor: Theme.textSecondary
}
