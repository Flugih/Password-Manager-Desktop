#ifndef NAVIGATION_MANAGER_H
#define NAVIGATION_MANAGER_H

#include <QObject>
#include <QtQml/qqmlregistration.h>

class NavigationManager : public QObject
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit NavigationManager(QObject *parent = nullptr);
    virtual ~NavigationManager() = default;

signals:
    void navigateTo(const QString& pageId);
    void navigateBack();

public slots:
    void goTo(const QString& pageId);
    void goBack();
};

#endif // NAVIGATION_MANAGER_H
