import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Theme 1.0
import AppointmentManager

ApplicationWindow {
    id: root
    visible: true
    width: 900
    height: 800
    minimumHeight: 800
    minimumWidth: 700
    title: "AppointX"
    color: Theme.backgroundColor

    property bool sidebarExpanded: false

    Row {
        anchors.fill: parent
        spacing: 0

        // Sidebar
        Rectangle {
            id: sideBar
            width: root.sidebarExpanded ? 200 : 64
            height: parent.height
            color: Theme.backgroundColor

            Behavior on width { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }

            Rectangle {
                width: 1
                height: parent.height
                anchors.right: parent.right
                color: Theme.borderColor
            }

            ColumnLayout {
                anchors.fill: parent
                anchors.topMargin: 16
                anchors.bottomMargin: 16
                spacing: 10

                // Collapse toggle
                RowLayout {
                    Layout.fillWidth: true
                    Layout.leftMargin: 16
                    Layout.rightMargin: 16
                    Layout.bottomMargin: 12

                    Image {
                        id: barImage
                        source: root.sidebarExpanded ? (Theme.darkMode ? "qrc:assets/sidebarLight1.png" : "qrc:assets/sidebarDark1.png") :
                                                       (Theme.darkMode ? "qrc:assets/sidebarLight2.png" : "qrc:assets/sidebarDark2.png")
                        Layout.preferredHeight: 30
                        Layout.preferredWidth: 30
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                        mipmap: true

                        MouseArea{
                            anchors.fill: parent
                            onClicked: root.sidebarExpanded = !root.sidebarExpanded
                        }
                    }

                    Item { Layout.fillWidth: true }
                }

                SidebarIcon {
                    icon: Theme.darkMode ? "qrc:assets/homeLight.png" : "qrc:assets/homeDark.png"
                    Layout.alignment: Qt.AlignHCenter
                    label: "Today"
                    expanded: root.sidebarExpanded
                    selected: stackView.currentItem === todayTab
                    onClicked: {

                        appointmentListModel.setFilter("today")
                        stackView.replace(todayTab)
                    }
                }
                SidebarIcon {
                    icon: Theme.darkMode ? "qrc:assets/calendarLight.png" : "qrc:assets/calendarDark.png"
                    Layout.alignment: Qt.AlignHCenter
                    label: "Calendar"
                    expanded: root.sidebarExpanded
                    selected: stackView.currentItem === calendarTab
                    onClicked:{

                        appointmentListModel.setFilter("all")
                        stackView.replace(calendarTab)
                    }
                }
                SidebarIcon {
                    icon: Theme.darkMode ? "qrc:assets/settingsLight.png" : "qrc:assets/settingsDark.png"
                    Layout.alignment: Qt.AlignHCenter
                    label: "Settings"
                    expanded: root.sidebarExpanded
                    selected: stackView.currentItem === settingsTab
                    onClicked: stackView.replace(settingsTab)
                }

                Item { Layout.fillHeight: true }
            }
        }

        // Right side: topbar + content stacked vertically
        ColumnLayout {
            width: parent.width - sideBar.width
            height: parent.height
            spacing: 0

            Behavior on width { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }

            // Top bar
            Rectangle {
                id: topBar
                Layout.fillWidth: true
                height: 64
                color: Theme.backgroundColor

                Rectangle {
                    width: parent.width
                    height: 1
                    anchors.bottom: parent.bottom
                    color: Theme.borderColor
                }

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 20
                    anchors.rightMargin: 20
                    spacing: 12

                    Text {
                        text: "AppointX"
                        font.pixelSize: Theme.fontSizeTitle
                        font.bold: true
                        font.italic: true
                        color: Theme.primaryColorDark
                        Layout.alignment: Qt.AlignVCenter
                    }

                    Item { Layout.fillWidth: true }

                    ToolButton {
                        text: "⟳"
                        font.pixelSize: 16
                        onClicked: appointmentListModel.refresh()
                    }
                    ToolButton {
                        text: "⚙"
                        font.pixelSize: 16
                        onClicked: stackView.replace(settingsTab)
                    }
                }
            }

            StackView {
                id: stackView
                Layout.fillWidth: true
                Layout.fillHeight: true
                pushEnter: Transition{}
                pushExit: Transition{}
                popEnter: Transition{}
                popExit: Transition{}
                replaceEnter: Transition{}
                replaceExit: Transition{}
                initialItem: todayTab
            }
        }
    }

    // Inside Main.qml, add this as a sibling to the Row, anchored over the content area
    RoundButton {
        id: addButton
        text: "+"
        font.pixelSize: 24
        visible:stackView.currentItem !== null && (stackView.currentItem.objectName === "todayPage" || stackView.currentItem.objectName === "calendarPage")
        width: 56; height: 56
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: 24
        z: 10

        background: Rectangle {
            radius: 28
            color: Theme.primaryColor
        }
        contentItem: Text {
            text: "+"
            color: Theme.textOnPrimary
            font.pixelSize: 26
            font.bold: true
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
        }

        onClicked: stackView.push(addEditPageComponent, { appointmentId: -1 })
    }

    Component {
        id: addEditPageComponent
        AddEditAppointmentPage {}
    }
    Component { id: todayTab; TodayPage {} }
    Component { id: calendarTab; CalendarPage {} }
    Component { id: settingsTab; SettingsPage {} }
}
