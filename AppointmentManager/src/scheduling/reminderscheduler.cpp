#include "reminderscheduler.h"
#include "QSqlQuery"
#include <QDateTime>

ReminderScheduler::ReminderScheduler(DatabaseManager *dbManager,
                                     NotificationService *notificationService,QObject *parent)
    : QObject{parent},m_dbManager(dbManager), m_notificationService(notificationService)
{
    m_timer = new QTimer(this);
    connect(m_timer, &QTimer::timeout, this, &ReminderScheduler::checkDueReminders);
}

void ReminderScheduler::start()
{

    checkDueReminders();
    m_timer->start(30000);
}

void ReminderScheduler::checkDueReminders()
{

    QVariantList due = m_dbManager->getDueReminders(QDateTime::currentDateTime());
    for(QVariant &item : due){
        QVariantMap map = item.toMap();

        int reminderId = map["id"].toInt();
        int appointmentId = map["appointmentId"].toInt();
        QString title = map["title"].toString();
        QString reminderAt = map["reminderAt"].toString();
        QString person  = map["person"].toString();

        m_notificationService->notify(title, "Appointment with " + person + " at " + reminderAt);
        m_dbManager->markReminderFired(reminderId);

        emit reminderFired(appointmentId, title, person);
    }

}
