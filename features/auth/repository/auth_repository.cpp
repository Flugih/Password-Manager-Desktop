#include "auth_repository.h"

#include "features/auth/model/request_data.h"
#include "features/auth/service/dto/login_model.h"
#include "features/auth/service/dto/register_model.h"
#include "features/auth/service/remote/login_source.h"
#include "features/auth/service/remote/register_source.h"

AuthRepository::AuthRepository(QObject *parent)
    : QObject{parent},
    _LoginSource(new LoginSource(nullptr, _Config->loginEndPoint)),
    _RegisterSource(new RegisterSource(nullptr, _Config->registerEndPoint))
{}

void AuthRepository::login(const QString &username,
                           const QString &password)
{
    LoginModel model{username, password};
    QJsonObject jsonObj = model.toJson();
    //QMap<QString, QString> headers = defineHeaders();

    auto onResult = [this] (const ResponseData& result)
    {
        QString message = "";
        int code = result.code;

        if (code != 200 && code != 404)
        {
            message = "Server connection error. Please try again later.";
        }

        emit loginFinished(message, code);
    };

    RequestData reqData{onResult, jsonObj};

    _LoginSource->login(reqData);
}

void AuthRepository::registerAccount(const QString &name,
                                     const QString &username,
                                     const QString &password)
{
    RegisterModel model{name, username, password};
    QJsonObject jsonObj = model.toJson();

    auto onResult = [this] (const ResponseData& result)
    {
        QString message = "";
        int code = result.code;

        // if (code != 200 && code != 404)
        // {
        //     message = "Server connection error. Please try again later.";
        // }

        emit registerAccountFinished(message, code);
    };

    RequestData reqData{onResult, jsonObj};

    _RegisterSource->registerAccount(reqData);
}
