#ifndef AUTH_REPOSITORY_H
#define AUTH_REPOSITORY_H

#include <QObject>

#include "core/config/config.h"

class LoginSource;
class RegisterSource;

class AuthRepository : public QObject
{
    Q_OBJECT
public:
    explicit AuthRepository(QObject *parent = nullptr);

    void login(const QString &username,
               const QString &password);

    void registerAccount(const QString &name,
                         const QString &username,
                         const QString &password);

private:
    Config* _Config = new Config();
    LoginSource* _LoginSource;
    RegisterSource* _RegisterSource;

signals:
    void loginFinished(const QString& message, int code);
    void registerAccountFinished(const QString& message, int code);

};

#endif // AUTH_REPOSITORY_H
