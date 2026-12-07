AppointmentManager/
├── CMakeLists.txt
├── README.md
│
├── src/
│   ├── main.cpp
│   │
│   ├── core/
│   │   ├── Appointment.h / .cpp          # Data model
│   │   └── AppointmentManager.h / .cpp   # Business logic — CRUD, conflict checks, status transitions
│   │
│   ├── database/
│   │   └── DatabaseManager.h / .cpp      # Connection, schema init, ALL SQL (appointments + reminders)
│   │
│   ├── scheduling/
│   │   ├── ReminderScheduler.h / .cpp    # QTimer checker + missed-reminder catch-up on startup
│   │   └── NotificationService.h / .cpp  # Platform notification wrapper
│   │
│   └── models/
│       └── AppointmentListModel.h / .cpp # Single model, filter param (all/today/week)
│
├── qml/
│   ├── Main.qml
│   ├── pages/
│   │   ├── TodayPage.qml
│   │   ├── CalendarPage.qml
│   │   ├── AppointmentDetailPage.qml
│   │   ├── AddEditAppointmentPage.qml
│   │   └── SettingsPage.qml
│   │
│   ├── components/
│   │   ├── AppointmentCard.qml
│   │   ├── ReminderPicker.qml
│   │   ├── StatusBadge.qml
│   │   └── DateTimePicker.qml
│   │
│   └── theme/
│       ├── Theme.qml
│       └── qmldir
│
└── resources/
    ├── resources.qrc
    └── icons/