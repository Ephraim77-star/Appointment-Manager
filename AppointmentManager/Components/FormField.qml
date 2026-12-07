import QtQuick
import QtQuick.Layouts
import Theme 1.0

ColumnLayout {
    id: root
    property string label: ""
    property bool required: false
    property bool hasFocus: false

    Layout.fillWidth: true
    spacing: 6

    RowLayout {
        spacing: 4
        Text {
            text: root.label
            font.pixelSize: Theme.fontSizeSmall
            font.bold: true
            color: root.hasFocus ? Theme.primaryColor : Theme.textSecondary
            Behavior on color { ColorAnimation { duration: 120 } }
        }
        Text {
            visible: root.required
            text: "*"
            color: Theme.statusMissed
            font.pixelSize: Theme.fontSizeSmall
        }
    }
}
