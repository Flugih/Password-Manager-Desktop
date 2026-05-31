#ifndef AUTH_VIEW_MODEL_H
#define AUTH_VIEW_MODEL_H

#include <QObject>
#include <QQmlEngine>

class AuthRepository;

class AuthViewModel : public QObject
{
    Q_OBJECT
    QML_ELEMENT
public:
    explicit AuthViewModel(QObject *parent = nullptr);

private:
    AuthRepository* _AuthRepository;

    enum Status {
        Unknown = 0,
        Ok = 200,
        Accepted = 202,
        BadRequest = 400,
        NotFound = 404,
        InternalError = 500
    };

    void processLoginFinished(const QString& message, int code) const;
    void processRegisterFinished(const QString& message, int code) const;

signals:
    void navigateToProfile();
    void displayMessage(const QString& message);

public slots:
    void login(const QString& username,
               const QString& password);

    void registerAccount(const QString& name,
                  const QString& username,
                  const QString& password);
};

#endif // AUTH_VIEW_MODEL_H
