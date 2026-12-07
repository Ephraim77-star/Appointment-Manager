#include "databasemanager.h"
#include <QStandardPaths>
#include <QDir>
#include <QDebug>
#include <QSqlQuery>
#include <QSqlError>

DatabaseManager::DatabaseManager(QObject *parent)
    : QObject{parent}
{

}

bool DatabaseManager::initialize()
{
    if (!createDb()) {
        return false;
    }
    createTables();
    return true;
}

bool DatabaseManager::createDb()
{

    QString path = QStandardPaths::writableLocation(QStandardPaths::AppDataLocation);
    QDir dir(path);
    if(!dir.exists()){

        dir.mkpath(".");
    }

    QString dbPath = path + "/Appointment.db";

    m_db = QSqlDatabase::addDatabase("QSQLITE");
    m_db.setDatabaseName(dbPath);

    if(m_db.open()){

        qDebug() << "Database created successfully at : " << dbPath;
        return true;
    }else{

        qDebug() << "Failed to create database " << m_db.lastError().text();
    }

    return false;
}

void DatabaseManager::createTables()
{

    QSqlQuery pragma(m_db);
    pragma.exec("PRAGMA foreign_keys = ON;");

    QSqlQuery query(m_db);

    if(!query.exec("CREATE TABLE IF NOT EXISTS appointments( id INTEGER PRIMARY KEY AUTOINCREMENT,"
                    "title TEXT NOT NULL, "
                    "person TEXT,"
                    "location TEXT,"
                    "date_time TEXT NOT NULL,"
                    "notes TEXT,"
                    "category TEXT,"
                    "status TEXT NOT NULL DEFAULT 'upcoming' "
                    "    CHECK (status IN('upcoming', 'completed', 'missed', 'cancelled')));")){

        qDebug() << "Failed to create table " << query.lastError().text();
    }else{

        qDebug() << " Appointments Table created successfully ";
    }

    if(!query.exec("CREATE INDEX IF NOT EXISTS idx_appointmen_datetime ON appointments(date_time);")){

        qDebug() << "Failed to created Index " << query.lastError().text();
    }else{

        qDebug() << " Index created successfully ";
    }


    if(!query.exec("CREATE TABLE IF NOT EXISTS reminders( id INTEGER PRIMARY KEY AUTOINCREMENT,"
                    "appointment_id  INTEGER  NOT NULL, "
                    "remind_at TEXT NOT NULL,"
                    "fired INTEGER DEFAULT 0,"
                    "FOREIGN KEY(appointment_id) REFERENCES appointments(id) ON DELETE CASCADE);")){

        qDebug() << "Failed to create reminders table " << query.lastError().text();
    }else{

        qDebug() << " Reminders Table created successfully ";
    }
}

int DatabaseManager::insert(QString &title, QString &person, QString &location, QString &dateTime, QString &notes, QString &category)
{
    QSqlQuery query(m_db);
    query.prepare("INSERT INTO appointments(title, person, location, date_time, notes, category) "
                  " VALUES("
                  ":title,"
                  ":person,"
                  ":location,"
                  ":date_time,"
                  ":notes,"
                  ":category)");

    query.bindValue(":title", title);
    query.bindValue(":person", person);
    query.bindValue(":location", location);
    query.bindValue(":date_time", dateTime);
    query.bindValue(":notes", notes);
    query.bindValue(":category", category);

    if(query.exec()){


        qDebug() << " Record added successfully ";

        return query.lastInsertId().toInt();

    }else{

        qDebug() << "Failed to add record : " << query.lastError().text();
    }


    return -1;
}

bool DatabaseManager::update(int &id, QString &title, QString &person, QString &location, QString &dateTime, QString &notes, QString &category, QString &status)
{

    QSqlQuery query(m_db);
    query.prepare("UPDATE appointments SET "
                  "title = :title,"
                  "person = :person,"
                  "location = :location,"
                  "date_time = :date_time,"
                  "notes = :notes,"
                  "category = :category,"
                  "status = :status "
                  " WHERE id = :id");

    query.bindValue(":id", id);
    query.bindValue(":title", title);
    query.bindValue(":person", person);
    query.bindValue(":location", location);
    query.bindValue(":date_time", dateTime);
    query.bindValue(":notes", notes);
    query.bindValue(":category", category);
    query.bindValue(":status", status);

    if(query.exec()){


        qDebug() << "Record updated successfully ";

        return true;

    }else{

        qDebug() << "Failed to update record : " << query.lastError().text();
    }

    return false;
}

bool DatabaseManager::deleteAppointment(int &id)
{
    QSqlQuery query(m_db);
    query.prepare("DELETE FROM appointments WHERE id = :id");

    query.bindValue(":id", id);

    if(query.exec()){


        qDebug() << "Record deleted successfully ";

        return true;

    }else{

        qDebug() << "Failed to delete record : " << query.lastError().text();
    }

    return false;
}

bool DatabaseManager::updateStatus(int &id, QString &status)
{

    QSqlQuery query(m_db);
    query.prepare("UPDATE appointments SET status = :status WHERE id = :id");

    query.bindValue(":id", id);
    query.bindValue(":status", status);

    if(query.exec()){


        qDebug() << "Status updated successfully ";

        return true;

    }else{

        qDebug() << "Failed to update status : " << query.lastError().text();
    }

    return false;
}

void DatabaseManager::insertReminder(const int &id, const QString &remindAt)
{

    QSqlQuery query(m_db);
    query.prepare("INSERT INTO reminders(appointment_id, remind_at)"
                  " VALUES(:appointment_id, :remind_at)");

    query.bindValue(":appointment_id", id);
    query.bindValue(":remind_at", remindAt);

    if(query.exec()){


        qDebug() << "Reminder added successfully ";

    }else{

        qDebug() << "Failed to add reminder : " << query.lastError().text();
    }


}

QVariantList DatabaseManager::getDueReminders(QDateTime dateTime)
{
    QString now = dateTime.toString(Qt::ISODate);
    QSqlQuery query(m_db);
    query.prepare("SELECT r.id, r.appointment_id, r.remind_at, a.title, a.person"
                  " FROM reminders r"
                  " JOIN appointments a ON a.id = r.appointment_id "
                  " WHERE r.fired = 0 AND r.remind_at <= :now ");

    query.bindValue(":now", now);

    if(!query.exec()){

        qDebug() << "Failed to get reminder : " << query.lastError().text();

        return {};
    }

    QVariantList list;
    while(query.next()){

        QVariantMap map;
        map["id"] = query.value("id").toInt();
        map["appointmentId"] = query.value("appointment_id").toInt();
        map["title"] = query.value("title").toString();
        map["reminderAt"] = query.value("remind_at").toString();
        map["person"] = query.value("person").toString();

        list.append(map);
    }

    return list;
}

void DatabaseManager::markReminderFired(int id)
{

    QSqlQuery query(m_db);
    query.prepare("UPDATE reminders SET fired = 1 WHERE id = :id ");

    query.bindValue(":id", id);

    if(query.exec()){


        qDebug() << "Reminder updated successfully ";

    }else{

        qDebug() << "Failed to update reminder : " << query.lastError().text();
    }

}


QVector<AppointmentData> DatabaseManager::getRecords()
{
    QSqlQuery query(m_db);
    query.prepare("SELECT * FROM appointments");

    if(!query.exec()){

        qDebug() << "Failed fetch record : " << query.lastError().text();
        return {};
    }
    QVector<AppointmentData> records;

    while(query.next()){

        AppointmentData appointmentData;
        appointmentData.id = query.value("id").toInt();
        appointmentData.title = query.value("title").toString();
        appointmentData.person = query.value("person").toString();
        appointmentData.location = query.value("location").toString();
        appointmentData.dateTime = query.value("date_time").toString();
        appointmentData.notes = query.value("notes").toString();
        appointmentData.category = query.value("category").toString();
        appointmentData.status = query.value("status").toString();


        records.append(appointmentData);

    }

    return records;
}


// databasemanager.cpp
QVector<AppointmentData> DatabaseManager::getAppointmentsByDateRange(const QDateTime &start, const QDateTime &end)
{
    QSqlQuery query(m_db);
    query.prepare("SELECT * FROM appointments WHERE date_time BETWEEN :start AND :end ORDER BY date_time ASC");
    query.bindValue(":start", start.toString(Qt::ISODate));
    query.bindValue(":end", end.toString(Qt::ISODate));

    if (!query.exec()) {
        qDebug() << "Failed to fetch appointments by range: " << query.lastError().text();
        return {};
    }

    QVector<AppointmentData> records;
    while (query.next()) {
        AppointmentData appointmentData;
        appointmentData.id = query.value("id").toInt();
        appointmentData.title = query.value("title").toString();
        appointmentData.person = query.value("person").toString();
        appointmentData.location = query.value("location").toString();
        appointmentData.dateTime = query.value("date_time").toString();
        appointmentData.notes = query.value("notes").toString();
        appointmentData.category = query.value("category").toString();
        appointmentData.status = query.value("status").toString();
        records.append(appointmentData);
    }
    return records;
}


// databasemanager.cpp
bool DatabaseManager::hasConflict(const QString &dateTime)
{
    QSqlQuery query(m_db);
    // Flag anything within 30 minutes either side as a conflict — adjust the window as you like
    query.prepare("SELECT COUNT(*) FROM appointments "
                  "WHERE status != 'cancelled' "
                  "AND ABS(strftime('%s', date_time) - strftime('%s', :date_time)) < 1800");
    query.bindValue(":date_time", dateTime);

    if (!query.exec()) {
        qDebug() << "Failed to check conflict: " << query.lastError().text();
        return false;
    }

    if (query.next()) {
        return query.value(0).toInt() > 0;
    }
    return false;
}

// databasemanager.cpp
AppointmentData DatabaseManager::getRecordById(int id)
{
    QSqlQuery query(m_db);
    query.prepare("SELECT * FROM appointments WHERE id = :id");
    query.bindValue(":id", id);

    AppointmentData appointmentData;
    if (query.exec() && query.next()) {
        appointmentData.id = query.value("id").toInt();
        appointmentData.title = query.value("title").toString();
        appointmentData.person = query.value("person").toString();
        appointmentData.location = query.value("location").toString();
        appointmentData.dateTime = query.value("date_time").toString();
        appointmentData.notes = query.value("notes").toString();
        appointmentData.category = query.value("category").toString();
        appointmentData.status = query.value("status").toString();
    }
    return appointmentData;
}


QVector<AppointmentData> DatabaseManager::getFilteredAppointments(const QDateTime &start, const QDateTime &end,
                                                                  const QString &searchQuery, const QString &category)
{
    QString sql = "SELECT * FROM appointments WHERE 1=1";

    if (start.isValid() && end.isValid()) {
        sql += " AND date_time BETWEEN :start AND :end";
    }
    if (!searchQuery.isEmpty()) {
        sql += " AND (title LIKE :search OR person LIKE :search OR location LIKE :search)";
    }
    if (category != "All" && !category.isEmpty()) {
        sql += " AND category = :category";
    }
    sql += " ORDER BY date_time ASC";

    QSqlQuery query(m_db);
    query.prepare(sql);

    if (start.isValid() && end.isValid()) {
        query.bindValue(":start", start.toString(Qt::ISODate));
        query.bindValue(":end", end.toString(Qt::ISODate));
    }
    if (!searchQuery.isEmpty()) {
        query.bindValue(":search", "%" + searchQuery + "%");
    }
    if (category != "All" && !category.isEmpty()) {
        query.bindValue(":category", category);
    }

    if (!query.exec()) {
        qDebug() << "Failed to fetch filtered appointments: " << query.lastError().text();
        return {};
    }

    QVector<AppointmentData> records;
    while (query.next()) {
        AppointmentData appointmentData;
        appointmentData.id = query.value("id").toInt();
        appointmentData.title = query.value("title").toString();
        appointmentData.person = query.value("person").toString();
        appointmentData.location = query.value("location").toString();
        appointmentData.dateTime = query.value("date_time").toString();
        appointmentData.notes = query.value("notes").toString();
        appointmentData.category = query.value("category").toString();
        appointmentData.status = query.value("status").toString();
        records.append(appointmentData);
    }
    return records;
}
