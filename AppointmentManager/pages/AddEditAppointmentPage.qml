import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0
import AppointmentManager

Item {
    id: root
    property int appointmentId: -1
    readonly property bool isEditMode: appointmentId !== -1
    objectName: "addEditPage"

    property var existing: isEditMode ? appointmentManager.getAppointmentById(appointmentId) : null

    Component.onCompleted: {
        if (isEditMode && existing) {
            titleField.text = existing.title
            personField.text = existing.person
            locationField.text = existing.location
            notesField.text = existing.notes
            categoryCombo.currentIndex = categoryCombo.indexOfValue(existing.category)
            dateTimePicker.selectedDateTime = new Date(existing.dateTime)
        }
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
                    text: root.isEditMode ? "Edit Appointment" : "New Appointment"
                    font.pixelSize: Theme.fontSizeBody
                    font.bold: true
                    color: Theme.textPrimary
                    Layout.fillWidth: true
                }
            }
        }

        Flickable {
            Layout.fillWidth: true
            Layout.fillHeight: true
            contentWidth: width
            contentHeight: form.implicitHeight + Theme.spacingLarge * 2
            clip: true
            boundsBehavior: Flickable.StopAtBounds

            ColumnLayout {
                id: form
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.margins: Theme.spacingLarge
                spacing: Theme.spacingLarge

                FormField {
                    label: "Title"
                    required: true
                    hasFocus: titleField.activeFocus
                    StyledTextField {
                        id: titleField
                        placeholderText: "e.g. Client meeting"
                    }
                }

                FormField {
                    label: "Person"
                    hasFocus: personField.activeFocus
                    StyledTextField {
                        id: personField
                        placeholderText: "Who's this with?"
                    }
                }

                FormField {
                    label: "Location"
                    hasFocus: locationField.activeFocus
                    StyledTextField {
                        id: locationField
                        placeholderText: "Office, virtual, address..."
                    }
                }

                FormField {
                    label: "Category"
                    StyledComboBox {
                        id: categoryCombo
                        model: ["Client", "Personal", "Official"]
                    }
                }

                FormField {
                    label: "Date & Time"
                    required: true
                    DateTimePicker {
                        id: dateTimePicker
                        Layout.fillWidth: true
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    visible: conflictWarning.hasConflict
                    Layout.preferredHeight: 44
                    radius: 10
                    color: Qt.rgba(0.75, 0.22, 0.17, 0.08)
                    border.color: Theme.statusMissed
                    border.width: 1

                    RowLayout {
                        anchors.fill: parent
                        anchors.margins: 10
                        spacing: 8

                        Text { text: "⚠️"; font.pixelSize: 16 }
                        Text {
                            text: "You already have something scheduled around this time."
                            color: Theme.statusMissed
                            font.pixelSize: Theme.fontSizeSmall
                            Layout.fillWidth: true
                            wrapMode: Text.WordWrap
                        }
                    }
                }
                QtObject {
                    id: conflictWarning
                    property bool hasConflict: dateTimePicker.selectedDateTime
                        ? appointmentManager.checkConflict(dateTimePicker.selectedDateTime.toISOString())
                        : false
                }

                FormField {
                    label: "Notes"
                    hasFocus: notesField.activeFocus
                    StyledTextArea {
                        id: notesField
                        Layout.preferredHeight: 90
                        placeholderText: "Anything to remember..."
                    }
                }

                FormField {
                    label: "Reminders"
                    ReminderPicker {
                        id: reminderPicker
                        Layout.fillWidth: true
                    }
                }

                Button {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 48
                    Layout.topMargin: Theme.spacingSmall
                    Layout.bottomMargin: Theme.spacingLarge
                    enabled: titleField.text.length > 0 && dateTimePicker.selectedDateTime !== null

                    background: Rectangle {
                        radius: Theme.radiusCard
                        color: parent.enabled
                               ? (parent.pressed ? Theme.primaryColorDark : Theme.primaryColor)
                               : Theme.borderColor
                        Behavior on color { ColorAnimation { duration: 100 } }
                    }
                    contentItem: Text {
                        text: root.isEditMode ? "Save Changes" : "Add Appointment"
                        color: Theme.textOnPrimary
                        font.bold: true
                        font.pixelSize: Theme.fontSizeBody
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    onClicked: {
                        var isoDateTime = dateTimePicker.selectedDateTime.toISOString()

                        if (root.isEditMode) {
                            appointmentManager.updateAppointment(
                                root.appointmentId,
                                titleField.text,
                                personField.text,
                                locationField.text,
                                isoDateTime,
                                notesField.text,
                                categoryCombo.currentValue,
                                root.existing.status
                            )
                        } else {
                            appointmentManager.addAppointment(
                                titleField.text,
                                personField.text,
                                locationField.text,
                                isoDateTime,
                                notesField.text,
                                categoryCombo.currentValue,
                                reminderPicker.selectedOffsets
                            )
                        }
                        stackView.pop()
                    }
                }
            }
        }
    }
}
