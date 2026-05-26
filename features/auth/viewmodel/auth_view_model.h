#ifndef AUTH_VIEW_MODEL_H
#define AUTH_VIEW_MODEL_H

#include <QObject>
#include <QQmlEngine>

class AuthViewModel : public QObject
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit AuthViewModel(QObject *parent = nullptr);

private:
    enum Status {
        Unknown = 0,
        Ok = 200,
        Accepted = 202,
        BadRequest = 400,
        NotFound = 404,
        InternalError = 500
    };

signals:
    void navigateToProfile();

public slots:
    void login(const QString& username,
               const QString& password);

    void registerAccount(const QString& name,
                  const QString& username,
                  const QString& password);
};

#endif // AUTH_VIEW_MODEL_H
