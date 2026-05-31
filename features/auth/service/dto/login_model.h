#ifndef LOGIN_MODEL_H
#define LOGIN_MODEL_H

#include "QString"
#include <qjsonobject.h>

struct LoginModel
{
    QString username;
    QString password;

    QJsonObject toJson() const {
        QJsonObject obj;

        obj["username"] = username;
        obj["password"] = password;

        return obj;
    }
};

#endif // LOGIN_MODEL_H
