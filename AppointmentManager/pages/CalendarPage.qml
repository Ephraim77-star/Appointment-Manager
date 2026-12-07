import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import AppointmentManager

Item {
    id: root

    Component.onCompleted: appointmentListModel.setFilter("all")
    objectName: "calendarPage"

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.spacingLarge
        spacing: Theme.spacingMedium

        // Header row: title + search
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spacingMedium

            Text {
                text: "Calendar"
                font.pixelSize: Theme.fontSizeTitle
                font.bold: true
                color: Theme.textPrimary
                Layout.fillWidth: true
            }

            Rectangle {
                Layout.preferredWidth: 220
                Layout.preferredHeight: 38
                radius: Theme.radiusPill
                color: Theme.cardBackground
                border.color: Theme.borderColor
                border.width: 1

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12
                    spacing: 6

                    Text {
                        text: "🔍"
                        font.pixelSize: 14
                        color: Theme.textSecondary
                    }

                    TextField {
                        id: searchField
                        Layout.fillWidth: true
                        placeholderText: "Search appointments..."
                        background: null
                        font.pixelSize: Theme.fontSizeBody
                        color: Theme.textPrimary
                        onTextChanged: appointmentListModel.setSearchQuery(text)
                    }
                }
            }
        }

        // Category filter chips
        RowLayout {
            Layout.fillWidth: true
            spacing: Theme.spacingSmall

            Repeater {
                model: ["All", "Client", "Personal", "Official"]
                delegate: FilterPill {
                    text: modelData
                    active: appointmentListModel.currentCategory === modelData
                    onClicked: appointmentListModel.setCategory(modelData)
                }
            }
        }

        // Grouped list
        ListView {
            id: listView
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: Theme.spacingSmall
            model: appointmentListModel

            section.property: "dateGroup"
            section.criteria: ViewSection.FullString
            section.delegate: Rectangle {
                width: listView.width
                height: 34
                color: Theme.backgroundColor

                Text {
                    anchors.left: parent.left
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 4
                    text: section
                    font.pixelSize: Theme.fontSizeSmall
                    font.bold: true
                    color: Theme.textSecondary
                }
            }

            delegate: AppointmentCard {
                width: listView.width
            }

            Text {
                anchors.centerIn: parent
                visible: listView.count === 0
                text: "No appointments found."
                color: Theme.textSecondary
                font.italic: true
            }
        }
    }
}
