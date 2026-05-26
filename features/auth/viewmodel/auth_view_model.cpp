#include "auth_view_model.h"

AuthViewModel::AuthViewModel(QObject *parent)
    : QObject{parent}
{}

void AuthViewModel::login(const QString &username,
                          const QString &password)
{
    qDebug().nospace() << "username: " << username << "\n"
                       << "password: " << password;
}

void AuthViewModel::registerAccount(const QString &name,
                                    const QString &username,
                                    const QString &password)
{

}
