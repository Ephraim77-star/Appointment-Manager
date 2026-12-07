import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0
import AppointmentManager

Item {
    id: root
    property int appointmentId: -1
    property var appointment: appointmentId !== -1 ? appointmentManager.getAppointmentById(appointmentId) : null
    readonly property bool hasData: appointment !== null && appointment !== undefined

    function refreshAppointment() {
        appointment = appointmentManager.getAppointmentById(appointmentId)
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.backgroundColor
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // Header bar
        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            color: Theme.headerBackground

            Rectangle {
                width: parent.width
                height: 1
                anchors.bottom: parent.bottom
                color: Theme.borderColor
            }

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 8
                anchors.rightMargin: 20
                spacing: 8

                ToolButton {
                    text: "←"
                    font.pixelSize: 20
                    onClicked: stackView.pop()
                }

                Text {
                    text: "Appointment Details"
                    font.pixelSize: Theme.fontSizeBody
                    font.bold: true
                    color: Theme.textPrimary
                    Layout.fillWidth: true
                }

                StatusBadge {
                    visible: root.hasData
                    status: root.hasData ? root.appointment.status : "upcoming"
                }
            }
        }

        Flickable {
            Layout.fillWidth: true
            Layout.fillHeight: true
            contentWidth: width
            contentHeight: detailColumn.implicitHeight + Theme.spacingLarge * 2
            clip: true
            boundsBehavior: Flickable.StopAtBounds

            ColumnLayout {
                id: detailColumn
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.margins: Theme.spacingLarge
                spacing: Theme.spacingLarge

                // Title
                Text {
                    text: root.hasData ? root.appointment.title : ""
                    font.pixelSize: Theme.fontSizeTitle
                    font.bold: true
                    color: Theme.textPrimary
                    Layout.fillWidth: true
                    wrapMode: Text.WordWrap
                }

                // Info card
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: infoColumn.implicitHeight + Theme.spacingMedium * 2
                    radius: Theme.radiusCard
                    color: Theme.cardBackground
                    border.color: Theme.borderColor
                    border.width: 1

                    ColumnLayout {
                        id: infoColumn
                        anchors.fill: parent
                        anchors.margins: Theme.spacingMedium
                        spacing: Theme.spacingMedium

                        DetailRow {
                            icon: "👤"; label: "Person"
                            value: root.hasData ? root.appointment.person : ""
                        }
                        DetailRow {
                            icon: "📍"; label: "Location"
                            value: root.hasData ? root.appointment.location : ""
                        }
                        DetailRow {
                            icon: "🗓️"; label: "Date & Time"
                            value: root.hasData ? Qt.formatDateTime(new Date(root.appointment.dateTime), "MMM d, yyyy — h:mm ap") : ""
                        }
                        DetailRow {
                            icon: "🏷️"; label: "Category"
                            value: root.hasData ? root.appointment.category : ""
                        }
                    }
                }

                // Notes card
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: notesColumn.implicitHeight + Theme.spacingMedium * 2
                    visible: root.hasData && root.appointment.notes.length > 0
                    radius: Theme.radiusCard
                    color: Theme.cardBackground
                    border.color: Theme.borderColor
                    border.width: 1

                    ColumnLayout {
                        id: notesColumn
                        anchors.fill: parent
                        anchors.margins: Theme.spacingMedium
                        spacing: Theme.spacingSmall

                        Text {
                            text: "Notes"
                            font.pixelSize: Theme.fontSizeSmall
                            font.bold: true
                            color: Theme.textSecondary
                        }
                        Text {
                            text: root.hasData ? root.appointment.notes : ""
                            font.pixelSize: Theme.fontSizeBody
                            color: Theme.textPrimary
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }
                    }
                }

                // Action buttons
                RowLayout {
                    Layout.fillWidth: true
                    Layout.topMargin: Theme.spacingSmall
                    spacing: Theme.spacingMedium
                    visible: root.hasData && root.appointment.status === "upcoming"

                    DetailActionButton {
                        text: "Mark Missed"
                        Layout.fillWidth: true
                        backgroundColor: Qt.rgba(0.75, 0.22, 0.17, 0.1)
                        textColor: Theme.statusMissed
                        onClicked: {
                            appointmentManager.updateStatus(root.appointmentId, "missed")
                            root.refreshAppointment()
                        }
                    }

                    DetailActionButton {
                        text: "Complete"
                        Layout.fillWidth: true
                        backgroundColor: Theme.statusCompleted
                        textColor: "#ffffff"
                        onClicked: {
                            appointmentManager.updateStatus(root.appointmentId, "completed")
                            root.refreshAppointment()
                        }
                    }
                }

                DetailActionButton {
                    text: "Edit Appointment"
                    Layout.fillWidth: true
                    backgroundColor: Theme.primaryColorLight
                    textColor: Theme.primaryColorDark
                    onClicked: stackView.push(editPageComponent, { appointmentId: root.appointmentId })
                }

                DetailActionButton {
                    text: "Delete Appointment"
                    Layout.fillWidth: true
                    Layout.bottomMargin: Theme.spacingLarge
                    backgroundColor: "transparent"
                    textColor: Theme.statusMissed
                    onClicked: confirmDeleteDialog.open()
                }
            }
        }
    }

    Component {
        id: editPageComponent
        AddEditAppointmentPage {}
    }

    Dialog {
        id: confirmDeleteDialog
        anchors.centerIn: parent
        modal: true
        title: "Delete this appointment?"
        standardButtons: Dialog.Yes | Dialog.No

        contentItem: Text {
            text: "This can't be undone."
            color: Theme.textSecondary
            wrapMode: Text.WordWrap
        }

        onAccepted: {
            appointmentManager.deleteAppointment(root.appointmentId)
            stackView.pop()
        }
    }
}
