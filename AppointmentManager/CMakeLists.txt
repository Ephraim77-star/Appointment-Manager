cmake_minimum_required(VERSION 3.16)

project(AppointmentManager VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Core Gui Qml Sql Widgets)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appAppointmentManager
    src/main.cpp

)

target_include_directories(appAppointmentManager PUBLIC
    src
    src/core
    src/database
    src/scheduling
    src/models
)
qt_add_qml_module(appAppointmentManager
    URI AppointmentManager
    QML_FILES
        Main.qml
        pages/TodayPage.qml
        pages/CalendarPage.qml
        pages/AppointmentDetailPage.qml
        pages/AddEditAppointmentPage.qml
        pages/SettingsPage.qml
        Components/AppointmentCard.qml
        Components/ReminderPicker.qml
        Components/StatusBadge.qml
        Components/DateTimePicker.qml
        Theme/Theme.qml
        Components/FilterPill.qml
        Components/SidebarIcon.qml
        Components/DetailRow.qml

    SOURCES
        src/core/Appointment.h
        src/core/Appointment.cpp
        src/core/AppointmentManager.h
        src/core/AppointmentManager.cpp

        src/database/DatabaseManager.h
        src/database/DatabaseManager.cpp

        src/scheduling/ReminderScheduler.h
        src/scheduling/ReminderScheduler.cpp
        src/scheduling/NotificationService.h
        src/scheduling/NotificationService.cpp

        src/models/AppointmentListModel.h
        src/models/AppointmentListModel.cpp
        RESOURCES Theme/qmldir
        QML_FILES Components/FormField.qml
        QML_FILES Components/AppearanceOption.qml
        QML_FILES Components/DetailActionButton.qml
        QML_FILES Components/StyledComboBox.qml Components/StyledTextArea.qml Components/StyledTextField.qml

)

qt_add_resources(appAppointmentManager "webresources"

    PREFIX "/"
    FILES

    assets/appointX.png

    assets/calendarDark.png
    assets/calendarLight.png
    assets/homeDark.png
    assets/homeLight.png
    assets/reminderDark.png
    assets/reminderLight.png
    assets/settingsDark.png
    assets/settingsLight.png
    assets/sidebarDark1.png
    assets/sidebarDark2.png
    assets/sidebarLight1.png
    assets/sidebarLight2.png



)
list(APPEND QML_DIRS ${CMAKE_SOURCE_DIR})
set(QML_IMPORT_PATH "${QML_DIRS}" CACHE STRING "Qt Creator 18.0.2")

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appAppointmentManager PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appAppointmentManager
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appAppointmentManager
    PRIVATE Qt6::Quick Qt6::Core
            Qt6::Gui Qt6::Qml Qt6::Sql Qt6::Widgets
)

include(GNUInstallDirs)
install(TARGETS appAppointmentManager
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
