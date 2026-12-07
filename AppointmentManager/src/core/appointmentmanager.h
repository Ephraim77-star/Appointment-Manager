#ifndef APPOINTMENTMANAGER_H
#define APPOINTMENTMANAGER_H

#include <QObject>
#include <QList>
#include "databasemanager.h"
#include "appointmentlistmodel.h"

class AppointmentManager : public QObject
{
    Q_OBJECT
public:
    explicit AppointmentManager(DatabaseManager *dbManager, AppointmentListModel *applistmodel,QObject *parent = nullptr);

    Q_INVOKABLE int addAppointment(QString title, QString person, QString location, QString dateTime, QString notes,  QString category, const QList<int> &selectedOffsets);
    Q_INVOKABLE bool updateAppointment(int id, QString title, QString person, QString location, QString dateTime, QString notes,  QString category, QString status);
    Q_INVOKABLE bool deleteAppointment(int id);
    Q_INVOKABLE bool updateStatus(int id, QString status);
    Q_INVOKABLE bool checkConflict(const QString &dateTime);
    Q_INVOKABLE QVariantMap getAppointmentById(int id);

private:

    DatabaseManager *databaseManager;
    AppointmentListModel *listmodel;
};

#endif // APPOINTMENTMANAGER_H
