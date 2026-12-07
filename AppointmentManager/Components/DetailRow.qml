import QtQuick
import QtQuick.Layouts
import AppointmentManager

RowLayout {
    property string icon: ""
    property string label: ""
    property string value: ""
    Layout.fillWidth: true
    spacing: 12
    visible: value.length > 0

    Text {
        text: icon
        font.pixelSize: 16
        Layout.preferredWidth: 24
    }

    ColumnLayout {
        spacing: 2
        Layout.fillWidth: true
        Text {
            text: label
            font.pixelSize: Theme.fontSizeSmall
            color: Theme.textSecondary
        }
        Text {
            text: value
            font.pixelSize: Theme.fontSizeBody
            color: Theme.textPrimary
            wrapMode: Text.WordWrap
            Layout.fillWidth: true
        }
    }
}
