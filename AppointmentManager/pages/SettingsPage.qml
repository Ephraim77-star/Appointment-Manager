import QtQuick
import QtQuick.Layouts
import Theme 1.0

Item {
    ColumnLayout {
        anchors.fill: parent
        anchors.margins: Theme.spacingLarge
        spacing: Theme.spacingLarge

        Text {
            text: "Appearance"
            font.pixelSize: Theme.fontSizeHeading
            font.bold: true
            color: Theme.textPrimary
        }

        Text {
            text: "Choose how AppointX looks."
            font.pixelSize: Theme.fontSizeBody
            color: Theme.textSecondary
        }

        RowLayout {
            spacing: Theme.spacingMedium

            AppearanceOption {
                label: "Light"
                active: !Theme.darkMode
                onClicked: Theme.darkMode = false
            }
            AppearanceOption {
                label: "Dark"
                active: Theme.darkMode
                onClicked: Theme.darkMode = true
            }
        }

        Item { Layout.fillHeight: true }
    }
}
