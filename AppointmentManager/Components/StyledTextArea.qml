import QtQuick
import QtQuick.Controls
import Theme 1.0

TextArea {
    id: control
    width: parent.width
    font.pixelSize: Theme.fontSizeBody
    color: Theme.textPrimary
    wrapMode: TextArea.Wrap
    leftPadding: 14
    rightPadding: 14
    topPadding: 12
    bottomPadding: 12
    placeholderTextColor: Theme.textSecondary

    background: Rectangle {
        radius: 10
        color: Theme.cardBackground
        border.color: control.activeFocus ? Theme.primaryColor : Theme.borderColor
        border.width: control.activeFocus ? 1.5 : 1

        Behavior on border.color { ColorAnimation { duration: 120 } }
    }
}
