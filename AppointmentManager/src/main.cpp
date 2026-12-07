#include <QApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QIcon>

#include "databasemanager.h"
#include "appointment.h"
#include "appointmentlistmodel.h"
#include "appointmentmanager.h"
#include "notificationservice.h"
#include "reminderscheduler.h"

int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    app.setWindowIcon(QIcon(":/assets/appointX.png"));

    QQmlApplicationEngine engine;

    DatabaseManager dbManager;
    if (!dbManager.initialize()) {
        qWarning() << "Failed to initialize database";
        return -1;
    }

    AppointmentListModel listModel(&dbManager);
    listModel.refresh();   // initial load so the UI has data on first paint

    AppointmentManager appointmentManager(&dbManager, &listModel);

    NotificationService notificationService;

    ReminderScheduler reminderScheduler(&dbManager, &notificationService);
    reminderScheduler.start();   // catches overdue reminders immediately, then polls every 30s

    engine.addImportPath("qrc:/qt/qml/AppointmentManager/");

    engine.rootContext()->setContextProperty("appointmentManager", &appointmentManager);
   engine.rootContext()->setContextProperty("appointmentListModel", &listModel);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("AppointmentManager", "Main");

    return app.exec();
}
