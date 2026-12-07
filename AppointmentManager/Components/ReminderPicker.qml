import QtQuick
import QtQuick.Layouts
import AppointmentManager

ColumnLayout {
    id: root
    property var selectedOffsets: []

    readonly property var options: [
        { label: "15 min before", minutes: 15 },
        { label: "1 hour before", minutes: 60 },
        { label: "1 day before", minutes: 1440 }
    ]

    spacing: 8

    Repeater {
        model: root.options
        delegate: Rectangle {
            Layout.fillWidth: true
            height: 40
            radius: 8
            color: root.selectedOffsets.indexOf(modelData.minutes) !== -1
                   ? Theme.primaryColorLight : Theme.cardBackground
            border.color: root.selectedOffsets.indexOf(modelData.minutes) !== -1
                   ? Theme.primaryColor : Theme.borderColor
            border.width: 1

            RowLayout {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 8

                Rectangle {
                    width: 18; height: 18
                    radius: 4
                    color: root.selectedOffsets.indexOf(modelData.minutes) !== -1
                           ? Theme.primaryColor : "transparent"
                    border.color: Theme.primaryColor
                    border.width: 1.5

                    Text {
                        anchors.centerIn: parent
                        visible: root.selectedOffsets.indexOf(modelData.minutes) !== -1
                        text: "✓"
                        color: Theme.textOnPrimary
                        font.pixelSize: 11
                        font.bold: true
                    }
                }

                Text {
                    text: modelData.label
                    font.pixelSize: Theme.fontSizeBody
                    color: Theme.textPrimary
                    Layout.fillWidth: true
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    var idx = root.selectedOffsets.indexOf(modelData.minutes)
                    var updated = root.selectedOffsets.slice()
                    if (idx === -1) {
                        updated.push(modelData.minutes)
                    } else {
                        updated.splice(idx, 1)
                    }
                    root.selectedOffsets = updated
                }
            }
        }
    }
}
