#ifndef APPOINTMENT_H
#define APPOINTMENT_H

#include <QObject>

struct AppointmentData
{
    int id;
    QString title;
    QString person;
    QString location;
    QString dateTime;
    QString notes;
    QString category;
    QString status;
};

class Appointment : public QObject
{
    Q_OBJECT
public:
    explicit Appointment(QObject *parent = nullptr);


signals:
};

#endif // APPOINTMENT_H
