#ifndef CONFIG_H
#define CONFIG_H

#include <QObject>

class Config : public QObject
{
    Q_OBJECT
public:
    explicit Config(QObject *parent = nullptr);

    // inline QString loginEndPoint() { return baseURL + "/auth/login"; }
    // inline QString registerEndPoint() { return baseURL + "/auth/register"; }

    const QString loginEndPoint = "http://127.0.0.1:8080/api/auth/login";
    const QString registerEndPoint = "http://127.0.0.1:8080/api/auth/register";

private:
    //const QString baseURL = "http://127.0.0.1:8080/api/";

};

#endif // CONFIG_H
