#ifndef BASE_SOURCE_H
#define BASE_SOURCE_H

#include <QObject>

#include "core/network/http_client.h"

//class HTTPClient;

class BaseSource : public QObject
{
    Q_OBJECT
public:
    explicit BaseSource(QObject *parent = nullptr, const QString& link = "");

protected:
    HTTPClient* _HTTPClient = new HTTPClient();
    QString _link;

};

#endif // BASE_SOURCE_H
