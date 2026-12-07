import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import Theme 1.0
import AppointmentManager

Rectangle {
    id: card
    height: 70
    radius: Theme.radiusCard
    color: Theme.cardBackground
    border.color: Theme.borderColor
    border.width: 1

    readonly property color statusColor: {
        switch (status) {
            case "upcoming":  return Theme.statusUpcoming
            case "completed": return Theme.statusCompleted
            case "missed":    return Theme.statusMissed
            case "cancelled": return Theme.statusCancelled
            default:          return Theme.statusCancelled
        }
    }

    layer.enabled: true
    layer.effect: MultiEffect {
        shadowEnabled: true
        shadowColor: "#14000000"
        shadowHorizontalOffset: 0
        shadowVerticalOffset: 2
        shadowBlur: 0.6
    }

    RowLayout {
        anchors.fill: parent
        anchors.margins: Theme.spacingMedium
        spacing: Theme.spacingMedium

        // Left accent bar — quick-scan status indicator
        Rectangle {
            width: 4
            Layout.fillHeight: true
            Layout.topMargin: 4
            Layout.bottomMargin: 4
            radius: 2
            color: card.statusColor
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            Text {
                text: title
                font.pixelSize: Theme.fontSizeBody
                font.bold: true
                color: Theme.textPrimary
                elide: Text.ElideRight
                Layout.fillWidth: true
            }
            Text {
                text: person
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.textSecondary
                visible: person.length > 0
                elide: Text.ElideRight
                Layout.fillWidth: true
            }
        }

        // Time pill — colored by status, not just "completed vs upcoming"
        Rectangle {
            Layout.preferredWidth: timeLabel.implicitWidth + 24
            Layout.preferredHeight: 30
            radius: 15
            color: Qt.rgba(card.statusColor.r, card.statusColor.g, card.statusColor.b, 0.12)
            border.color: card.statusColor
            border.width: 1

            Text {
                id: timeLabel
                anchors.centerIn: parent
                text: Qt.formatTime(new Date(dateTime), "h:mm ap")
                font.pixelSize: Theme.fontSizeSmall
                font.bold: true
                color: card.statusColor
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: stackView.push(detailPageComponent, { appointmentId: id })
    }

    AppointmentDetailPage{
        id: detailPageComponent
        visible: false
    }

    Behavior on color { ColorAnimation { duration: 120 } }
}
