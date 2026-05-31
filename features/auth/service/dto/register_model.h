#ifndef REGISTER_MODEL_H
#define REGISTER_MODEL_H

#include "QString"
#include <qjsonobject.h>

struct RegisterModel
{
    QString name;
    QString username;
    QString password;

    QJsonObject toJson() const {
        QJsonObject obj;

        obj["name"] = name;
        obj["username"] = username;
        obj["password"] = password;

        return obj;
    }
};

#endif // REGISTER_MODEL_H
