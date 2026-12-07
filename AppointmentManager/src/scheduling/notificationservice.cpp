#include "notificationservice.h"

NotificationService::NotificationService(QObject *parent)
    : QObject{parent}
{
    m_trayIcon = new QSystemTrayIcon(this);
    m_trayIcon->setIcon(QIcon(":/assets/appointX.png"));   // needs a visible icon to work on most platforms
    m_trayIcon->show();
}

void NotificationService::notify(const QString &title, const QString &message)
{

    if(QSystemTrayIcon::isSystemTrayAvailable()){

        m_trayIcon->showMessage(title,message,QSystemTrayIcon::Information,5000);
    }else {
        qDebug() << "System tray unavailable — notification skipped:" << title;
    }
}
