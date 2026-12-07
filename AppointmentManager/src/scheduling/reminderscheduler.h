#ifndef REMINDERSCHEDULER_H
#define REMINDERSCHEDULER_H

#include <QObject>
#include <QTimer>
#include "databasemanager.h"
#include "notificationservice.h"


class ReminderScheduler : public QObject
{
    Q_OBJECT
public:
    explicit ReminderScheduler(DatabaseManager *dbManager,
                               NotificationService *notificationService,QObject *parent = nullptr);

    void start();
    void checkMissedonStartup();

signals:
    void reminderFired(int appointmentId, QString title, QString person);
    void missedRemindersFound(int count);

private slots:
    void checkDueReminders();

private:
    QTimer *m_timer;
    DatabaseManager *m_dbManager;
    NotificationService *m_notificationService;

};

#endif // REMINDERSCHEDULER_H
