import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import AppointmentManager

ColumnLayout {
    id: root
    property var selectedDateTime: null

    Layout.fillWidth: true
    spacing: 4

    RowLayout {
        Layout.fillWidth: true
        spacing: 8

        // Date field
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            Text {
                text: "Date"
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textSecondary
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 40
                radius: 8
                color: Theme.cardBackground
                border.color: dateField.activeFocus ? Theme.primaryColor : Theme.borderColor
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 10
                    anchors.rightMargin: 10
                    spacing: 6

                    Text {
                        text: "📅"
                        font.pixelSize: 14
                    }

                    TextField {
                        id: dateField
                        Layout.fillWidth: true
                        placeholderText: "YYYY-MM-DD"
                        font.pixelSize: Theme.fontSizeBody
                        color: Theme.textPrimary
                        background: null
                        leftPadding: 0
                        onTextChanged: root.updateDateTime()
                    }
                }
            }
        }

        // Time field
        ColumnLayout {
            Layout.preferredWidth: 130
            spacing: 2

            Text {
                text: "Time"
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textSecondary
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 40
                radius: 8
                color: Theme.cardBackground
                border.color: timeField.activeFocus ? Theme.primaryColor : Theme.borderColor
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 10
                    anchors.rightMargin: 10
                    spacing: 6

                    Text {
                        text: "🕐"
                        font.pixelSize: 14
                    }

                    TextField {
                        id: timeField
                        Layout.fillWidth: true
                        placeholderText: "HH:MM"
                        font.pixelSize: Theme.fontSizeBody
                        color: Theme.textPrimary
                        background: null
                        leftPadding: 0
                        onTextChanged: root.updateDateTime()
                    }
                }
            }
        }
    }

    Text {
        visible: dateField.text.length > 0 && root.selectedDateTime === null
        text: "Enter a valid date and time"
        color: Theme.statusMissed
        font.pixelSize: Theme.fontSizeSmall
    }

    function updateDateTime() {
        if (dateField.text.length === 10 && timeField.text.length === 5) {
            var parsed = new Date(dateField.text + "T" + timeField.text + ":00")
            if (!isNaN(parsed.getTime())) {
                root.selectedDateTime = parsed
                return
            }
        }
        root.selectedDateTime = null
    }
}
