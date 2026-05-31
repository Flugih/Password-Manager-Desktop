#ifndef REGISTER_SOURCE_H
#define REGISTER_SOURCE_H

#include <QObject>

#include "features/auth/model/request_data.h"
#include "base_source.h"

class RegisterSource : public BaseSource
{
    Q_OBJECT
public:
    explicit RegisterSource(QObject *parent = nullptr, const QString& link = "");

    void registerAccount(const RequestData& reqData);

};

#endif // REGISTER_SOURCE_H
