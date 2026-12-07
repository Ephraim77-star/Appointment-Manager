#ifndef NOTIFICATIONSERVICE_H
#define NOTIFICATIONSERVICE_H

#include <QObject>
#include <QWidget>
#include <QtWidgets/QSystemTrayIcon>

class NotificationService : public QObject
{
    Q_OBJECT
public:
    explicit NotificationService(QObject *parent = nullptr);

    void notify(const QString &title, const QString &message);


private:

    QSystemTrayIcon *m_trayIcon;
};

#endif // NOTIFICATIONSERVICE_H
