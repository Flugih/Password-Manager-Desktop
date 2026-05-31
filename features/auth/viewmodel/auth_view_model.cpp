#include "auth_view_model.h"

#include "features/auth/repository/auth_repository.h"

AuthViewModel::AuthViewModel(QObject *parent)
    : QObject{parent},
    _AuthRepository(new AuthRepository())
{
    connect(_AuthRepository, &AuthRepository::loginFinished,
            this, &AuthViewModel::processLoginFinished);
}

void AuthViewModel::processLoginFinished(const QString &message, int code) const
{
    switch (code)
    {
    case AuthViewModel::Status::Ok:
        //emit const_cast<AuthViewModel*>(this)->navigateToVerifyCode();
        emit const_cast<AuthViewModel*>(this)->navigateToProfile();
        break;
    default:
        //emit const_cast<AuthViewModel*>(this)->displayMessage("Server connection error. Please try again later.");
        emit const_cast<AuthViewModel*>(this)->displayMessage(message);
        break;
    }
}

void AuthViewModel::processRegisterFinished(const QString &message, int code) const
{
    // qDebug().nospace() << "Message: " << message << "\t"
    //                    << "Code:" << code;

    qDebug() << "processRegisterFinished";
}

void AuthViewModel::login(const QString &username,
                          const QString &password)
{
    // qDebug().nospace() << "username: " << username << "\n"
    //                    << "password: " << password;
    _AuthRepository->login(username, password);
}

void AuthViewModel::registerAccount(const QString &name,
                                    const QString &username,
                                    const QString &password)
{
    _AuthRepository->registerAccount(name, username, password);
}
