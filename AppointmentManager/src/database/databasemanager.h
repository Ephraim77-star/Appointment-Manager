#ifndef DATABASEMANAGER_H
#define DATABASEMANAGER_H

#include <QObject>
#include <QtSql/QSql>
#include <QSqlDatabase>
#include <QVariantList>
#include <QVariantMap>
#include "appointment.h"

class DatabaseManager : public QObject
{
    Q_OBJECT
public:
    explicit DatabaseManager(QObject *parent = nullptr);

    bool initialize();
    bool createDb();
    void createTables();
    int insert(QString &title, QString &person, QString &location, QString &dateTime, QString &notes,  QString &category);
    bool update(int &id, QString &title, QString &person, QString &location, QString &dateTime, QString &notes,  QString &category, QString &status);
    bool deleteAppointment(int &id);
    bool updateStatus(int &id, QString &status);
    void insertReminder(const int &id,const QString &remindAt);
    QVariantList getDueReminders(QDateTime dateTime);
    void markReminderFired(int id);

    QVector<AppointmentData> getRecords();
    QVector<AppointmentData> getAppointmentsByDateRange(const QDateTime &start, const QDateTime &end);
    bool hasConflict(const QString &dateTime);
    AppointmentData getRecordById(int id);
    QVector<AppointmentData> getFilteredAppointments(const QDateTime &start, const QDateTime &end,
                                                     const QString &searchQuery, const QString &category);

signals:


private:

    QSqlDatabase m_db;

};

#endif // DATABASEMANAGER_H
