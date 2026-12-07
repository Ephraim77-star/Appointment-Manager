import QtQuick
import QtQuick.Layouts
import Theme 1.0

Rectangle {
    id: itemRoot
    property string icon: ""
    property string label: ""
    property bool selected: false
    property bool expanded: true
    signal clicked

    Layout.fillWidth: true
    Layout.leftMargin: 8
    Layout.rightMargin: 8
    Layout.preferredHeight: 42
    radius: 10
    color: selected ? Theme.primaryColorLight : "transparent"

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        spacing: 12

        Image {

            source: itemRoot.icon
            Layout.preferredHeight: 30
            Layout.preferredWidth: 30
            smooth: true
            mipmap: true
            fillMode: Image.PreserveAspectFit
        }

        Text {
            text: itemRoot.label
            visible: itemRoot.expanded
            font.pixelSize: Theme.fontSizeBody
            font.bold: itemRoot.selected
            color: itemRoot.selected ? Theme.primaryColorDark : Theme.textSecondary
            Layout.fillWidth: true
            elide: Text.ElideRight
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: itemRoot.clicked()
        cursorShape: Qt.PointingHandCursor
    }

    Behavior on color { ColorAnimation { duration: 120 } }
}
