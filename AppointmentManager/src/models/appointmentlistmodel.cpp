#include "appointmentlistmodel.h"
#include <QDate>
#include <QTime>
#include <QDateTime>

AppointmentListModel::AppointmentListModel(DatabaseManager *dbManager,QObject *parent)
    : QAbstractListModel{parent}, databaseManager(dbManager)
{}

int AppointmentListModel::rowCount(const QModelIndex &parent) const
{


    return m_appointments.size();
}

QVariant AppointmentListModel::data(const QModelIndex &index, int role) const
{

    if(!index.isValid()) return QVariant(false);

    const AppointmentData &appt = m_appointments.at(index.row());

    switch (role) {

    case IdRole : return appt.id;

        break;
    case TitleRole : return appt.title;

        break;
    case PersonRole : return appt.person;

        break;
    case LocationRole : return appt.location;

        break;
    case DateTimeRole : return appt.dateTime;

        break;
    case NotesRole : return appt.notes;

        break;
    case CategoryRole : return appt.category;

        break;
    case StatusRole : return appt.status;

        break;
    case DateGroupRole: return computeDateGroup(appt.dateTime);

        break;
    default:
        break;
    }

    return QVariant(false);
}

QHash<int, QByteArray> AppointmentListModel::roleNames() const
{

    QHash<int, QByteArray> roles;

    roles[IdRole] = "id";
    roles[TitleRole] = "title";
    roles[PersonRole] = "person";
    roles[LocationRole] = "location";
    roles[DateTimeRole] = "dateTime";
    roles[NotesRole] = "notes";
    roles[CategoryRole] = "category";
    roles[StatusRole] = "status";
    roles[DateGroupRole] = "dateGroup";

    return roles;

}

void AppointmentListModel::refresh()
{

    beginResetModel();
    if (m_currentFilter == "today") {
        QDate today = QDate::currentDate();
        m_appointments = databaseManager->getAppointmentsByDateRange(
            QDateTime(today, QTime(0, 0, 0)),
            QDateTime(today, QTime(23, 59, 59))
            );
    } else if (m_currentFilter == "week") {
        QDate today = QDate::currentDate();

        // Qt::DayOfWeek: Monday = 1 ... Sunday = 7
        // Convert to Sunday-indexed: Sunday = 0, Monday = 1, ..., Saturday = 6
        int daysSinceSunday = today.dayOfWeek() % 7;
        QDate sunday = today.addDays(-daysSinceSunday);
        QDate saturday = sunday.addDays(6);

        m_appointments = databaseManager->getFilteredAppointments(
            QDateTime(sunday, QTime(0, 0, 0)),
            QDateTime(saturday, QTime(23, 59, 59)),
            m_searchQuery,
            m_currentCategory
            );
    } else {
        m_appointments = databaseManager->getFilteredAppointments(
            QDateTime(),   // null = no lower bound
            QDateTime(),   // null = no upper bound
            m_searchQuery,
            m_currentCategory
            );
    }

    endResetModel();

    emit sizeChanged();
}


QString AppointmentListModel::computeDateGroup(const QString &isoDateTime) const
{
    QDate apptDate = QDateTime::fromString(isoDateTime, Qt::ISODate).date();
    QDate today = QDate::currentDate();

    if (apptDate == today) {
        return "Today";
    } else if (apptDate == today.addDays(1)) {
        return "Tomorrow";
    } else if (apptDate == today.addDays(-1)) {
        return "Yesterday";
    } else if (apptDate > today && apptDate <= today.addDays(6)) {
        return apptDate.toString("dddd");   // up to 6 days ahead — weekday name
    } else {
        return apptDate.toString("MMM d, yyyy");   // 2+ days ago, or 7+ days ahead — actual date
    }
}
// appointmentlistmodel.cpp
void AppointmentListModel::setFilter(const QString &filter)
{
    m_currentFilter = filter;
    refresh();
}


void AppointmentListModel::setSearchQuery(const QString &query)
{
    m_searchQuery = query;
    refresh();
}

void AppointmentListModel::setCategory(const QString &category)
{
    m_currentCategory = category;
    emit currentCategoryChanged();
    refresh();
}

QString AppointmentListModel::currentCategory() const
{
    return m_currentCategory;
}


