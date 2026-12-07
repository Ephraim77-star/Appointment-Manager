import QtQuick
import QtQuick.Controls
import Theme 1.0

ComboBox {
    id: control
    width: parent.width
    height: 46
    font.pixelSize: Theme.fontSizeBody

    background: Rectangle {
        radius: 10
        color: Theme.cardBackground
        border.color: control.activeFocus || control.popup.visible ? Theme.primaryColor : Theme.borderColor
        border.width: 1

        Behavior on border.color { ColorAnimation { duration: 120 } }
    }

    contentItem: Text {
        text: control.displayText
        font.pixelSize: Theme.fontSizeBody
        color: Theme.textPrimary
        verticalAlignment: Text.AlignVCenter
        leftPadding: 14
        elide: Text.ElideRight
    }

    indicator: Text {
        text: "▾"
        color: Theme.textSecondary
        font.pixelSize: 14
        anchors.right: parent.right
        anchors.rightMargin: 14
        anchors.verticalCenter: parent.verticalCenter
    }

    popup: Popup {
        y: control.height + 4
        width: control.width
        padding: 4
        background: Rectangle {
            radius: 10
            color: Theme.cardBackground
            border.color: Theme.borderColor
            border.width: 1
        }
        contentItem: ListView {
            implicitHeight: contentHeight
            model: control.popup.visible ? control.delegateModel : null
            clip: true
        }
    }

    delegate: ItemDelegate {
        width: control.width
        height: 40
        highlighted: control.highlightedIndex === index
        background: Rectangle {
            color: highlighted ? Theme.primaryColorLight : "transparent"
            radius: 8
        }
        contentItem: Text {
            text: modelData
            color: Theme.textPrimary
            font.pixelSize: Theme.fontSizeBody
            leftPadding: 10
            verticalAlignment: Text.AlignVCenter
        }
    }
}
