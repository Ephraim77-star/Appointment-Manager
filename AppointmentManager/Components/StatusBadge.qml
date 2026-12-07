import QtQuick
import QtQuick.Layouts
import AppointmentManager

Rectangle {
    id: badge
    property string status: "upcoming"

    readonly property color statusColor: {
        switch (status) {
            case "upcoming":  return Theme.statusUpcoming
            case "completed": return Theme.statusCompleted
            case "missed":    return Theme.statusMissed
            case "cancelled": return Theme.statusCancelled
            default:          return Theme.statusCancelled
        }
    }

    readonly property string statusLabel: {
        switch (status) {
            case "upcoming":  return "Upcoming"
            case "completed": return "Completed"
            case "missed":    return "Missed"
            case "cancelled": return "Cancelled"
            default:          return status
        }
    }

    width: label.implicitWidth + 20
    height: 26
    radius: Theme.radiusPill
    color: Qt.rgba(statusColor.r, statusColor.g, statusColor.b, 0.12)
    border.color: statusColor
    border.width: 1

    RowLayout {
        anchors.centerIn: parent
        spacing: 6

        Rectangle {
            width: 6; height: 6
            radius: 3
            color: badge.statusColor
            Layout.alignment: Qt.AlignVCenter
        }

        Text {
            id: label
            text: badge.statusLabel
            font.pixelSize: Theme.fontSizeSmall
            font.bold: true
            color: badge.statusColor
        }
    }
}
