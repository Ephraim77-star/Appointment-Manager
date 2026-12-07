import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import Theme 1.0
import AppointmentManager

Item {
    id: root
    property string activeFilter: "today"
    property int listSize: appointmentListModel.rowCount()
    objectName: "todayPage"

    Flickable {
        anchors.fill: parent
        anchors.margins: Theme.spacingLarge
        contentHeight: contentColumn.height
        clip: true

        ColumnLayout {
            id: contentColumn
            width: parent.width
            spacing: Theme.spacingMedium

            // Hero summary card
            Rectangle {
                id:heroCard
                Layout.fillWidth: true
                Layout.preferredHeight: 200
                radius: Theme.radiusCard
                color:Theme.cardBackground
                border.color: Theme.borderColor
                border.width: 1


                RowLayout {
                    anchors.fill: parent
                    anchors.margins: 20
                    spacing: 24

                    ColumnLayout {
                        spacing: 4
                        Text {
                            text: listSize + ""
                            font.pixelSize: 40
                            font.bold: true
                            color: Theme.primaryColorDark
                        }
                        Text {
                            text: "Total Appointments"
                            font.pixelSize: Theme.fontSizeSmall
                            color: Theme.textPrimary
                        }
                    }

                    Item { Layout.fillWidth: true }

                    Rectangle {
                        Layout.preferredWidth: parent.width/2 + 10
                        Layout.preferredHeight: parent.height - 10
                        radius: Theme.radiusCard
                        color: Theme.cardBackground
                        Layout.margins: 10
                        Layout.alignment: Qt.AlignVCenter
                        border.color: Theme.borderColor
                        border.width: 1

                        layer.enabled: true
                        layer.effect: MultiEffect {
                            shadowEnabled: true
                            shadowColor: "#14000000"
                            shadowHorizontalOffset: 0
                            shadowVerticalOffset: 2
                            shadowBlur: 0.6
                        }

                        Column {
                            spacing: 4
                            anchors.fill: parent
                            anchors.margins: 10

                            Text {
                                id:dayText
                                text: "Today"
                                anchors.top: parent.top
                                anchors.right: parent.right
                                font.pixelSize: 18
                                color: Theme.textPrimary

                            }
                            Text {
                                anchors.top: dayText.bottom
                                anchors.margins: 5
                                anchors.right: parent.right
                                text: Qt.formatDate(new Date(), "MMM d, yyyy")
                                font.pixelSize: 15
                                font.bold: true
                                color: Theme.textPrimary

                            }

                            Text {

                                anchors.margins: 10
                                anchors.left: parent.left
                                anchors.horizontalCenter: parent.horizontalCenter
                                text: qsTr("Manage your \nappointments, \nmake workflow easier ")
                                wrapMode: Text.WordWrap
                                font.bold: true
                                color: Theme.textPrimary
                                font.pixelSize: 20
                            }
                        }

                    }

                }
            }


            // Today / This Week pill toggle
            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                spacing: Theme.spacingSmall

                FilterPill {
                    text: "Today"
                    active: root.activeFilter === "today"
                    onClicked: {
                        root.activeFilter = "today"
                        appointmentListModel.setFilter("today")
                    }
                }
                FilterPill {
                    text: "This Week"
                    active: root.activeFilter === "week"
                    onClicked: {
                        root.activeFilter = "week"
                        appointmentListModel.setFilter("week")
                    }
                }


            }

            // Appointment list card
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: Math.max(180, listView.contentHeight + 70)
                radius: Theme.radiusCard
                color: Theme.cardBackground
                border.color: Theme.borderColor
                border.width: 1

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 16
                    spacing: 8

                    RowLayout {
                        Layout.fillWidth: true
                        Text {
                            text: root.activeFilter === "today" ? "Today's Appointments" : "This Week's Appointments"
                            font.pixelSize: Theme.fontSizeBody
                            font.bold: true
                            color: Theme.textPrimary
                            Layout.fillWidth: true
                        }
                        Text {
                            text: "Total: " + listSize
                            font.pixelSize: Theme.fontSizeSmall
                            color: Theme.textSecondary
                        }
                    }

                    Rectangle { Layout.fillWidth: true; height: 1; color: Theme.borderColor }

                    ListView {
                        id: listView
                        Layout.fillWidth: true
                        Layout.preferredHeight: contentHeight
                        interactive: false
                        model: appointmentListModel
                        spacing: 4

                        section.property: root.activeFilter === "week" ? "dateGroup" : ""
                        section.criteria: ViewSection.FullString
                        section.delegate: Rectangle {
                            width: listView.width
                            height: 30
                            color: "transparent"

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
                    }

                    // Replace the plain Text in TodayPage's empty state with:
                    ColumnLayout {
                        visible: listSize === 0
                        Layout.alignment: Qt.AlignHCenter
                        Layout.topMargin: 12
                        spacing: 8

                        Text {
                            text: "No appointments — enjoy the calm."
                            color: Theme.textSecondary
                            font.italic: true
                            Layout.alignment: Qt.AlignHCenter
                        }
                        Button {
                            text: "Add your first appointment"
                            Layout.alignment: Qt.AlignHCenter
                            background: Rectangle { radius: Theme.radiusPill; color: Theme.primaryColorLight }
                            contentItem: Text {
                                text: "Add your first appointment"
                                color: Theme.primaryColorDark
                                font.bold: true
                                horizontalAlignment: Text.AlignHCenter
                            }
                            onClicked: stackView.push(addEditPageComponent, { appointmentId: -1 })
                        }
                    }

                }
            }
        }
    }

    Connections{
        target: appointmentListModel

        function onSizeChanged(){


            listSize = appointmentListModel.rowCount()
        }
    }
}
