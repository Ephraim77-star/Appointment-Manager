#include "appointmentmanager.h"
#include <QDateTime>

AppointmentManager::AppointmentManager(DatabaseManager *dbManager, AppointmentListModel *applistmodel,QObject *parent)
    : QObject{parent}, databaseManager(dbManager), listmodel(applistmodel)
{}

int AppointmentManager::addAppointment(QString title, QString person, QString location, QString dateTime, QString notes, QString category, const QList<int> &selectedOffsets)
{

    QDateTime appointmentDate = QDateTime::fromString(dateTime, Qt::ISODate);
    int id = databaseManager->insert(title, person, location, dateTime, notes, category);

    for(int minuites : selectedOffsets){

        QDateTime remindAt = appointmentDate.addSecs(-minuites * 60);
        databaseManager->insertReminder(id, remindAt.toString(Qt::ISODate));

    }

    listmodel->refresh();
    return id;
}



bool AppointmentManager::updateAppointment(int id, QString title, QString person, QString location, QString dateTime, QString notes, QString category, QString status)
{

    bool success = databaseManager->update(id, title, person, location, dateTime, notes, category, status);

    listmodel->refresh();
    return success;
}

bool AppointmentManager::deleteAppointment(int id)
{

    bool success = databaseManager->deleteAppointment(id);

    listmodel->refresh();
    return success;
}

bool AppointmentManager::updateStatus(int id, QString status)
{

    bool success = databaseManager->updateStatus(id, status);

    listmodel->refresh();
    return success;
}


// appointmentmanager.cpp
bool AppointmentManager::checkConflict(const QString &dateTime)
{
    return databaseManager->hasConflict(dateTime);
}

QVariantMap AppointmentManager::getAppointmentById(int id)
{
    AppointmentData data = databaseManager->getRecordById(id);

    QVariantMap map;
    map["id"] = data.id;
    map["title"] = data.title;
    map["person"] = data.person;
    map["location"] = data.location;
    map["dateTime"] = data.dateTime;
    map["notes"] = data.notes;
    map["category"] = data.category;
    map["status"] = data.status;
    return map;
}
