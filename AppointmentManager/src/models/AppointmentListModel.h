#ifndef APPOINTMENTLISTMODEL_H
#define APPOINTMENTLISTMODEL_H

#include <QObject>
#include <QAbstractListModel>
#include <QVector>
#include "core/appointment.h"
#include "database/databasemanager.h"

class AppointmentListModel : public QAbstractListModel
{
    Q_OBJECT

    Q_PROPERTY(QString currentCategory READ currentCategory NOTIFY currentCategoryChanged)

public:
    explicit AppointmentListModel(DatabaseManager *dbManager, QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent) const;
    QVariant data(const QModelIndex &index, int role) const;
    QHash<int, QByteArray> roleNames() const;
    void refresh();
    Q_INVOKABLE void setFilter(const QString &filter);
    Q_INVOKABLE void setSearchQuery(const QString &query);
    Q_INVOKABLE void setCategory(const QString &category);

    QString currentCategory() const;


    enum{

        IdRole = Qt::UserRole,
        TitleRole,
        PersonRole,
        LocationRole,
        DateTimeRole,
        NotesRole,
        CategoryRole,
        StatusRole,
        DateGroupRole
    };

signals:

    void sizeChanged();
    void currentCategoryChanged();

    // QAbstractItemModel interface
private:

    QString computeDateGroup(const QString &isoDateTime) const;

    QVector<AppointmentData> m_appointments;
    DatabaseManager *databaseManager;

    QString m_currentFilter = "today";
    QString m_searchQuery = "";
    QString m_currentCategory = "All";

};

#endif // APPOINTMENTLISTMODEL_H
