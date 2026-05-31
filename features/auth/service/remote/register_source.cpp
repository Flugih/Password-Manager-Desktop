#include "register_source.h"

#include "features/auth/model/response_data.h"

RegisterSource::RegisterSource(QObject *parent, const QString& link)
    : BaseSource(parent, link)
{}

void RegisterSource::registerAccount(const RequestData &reqData)
{
    _HTTPClient->sendRequest(
        HTTPClient::RequestTypes::POST,
        reqData.jsonObj,
        _link,
        reqData.headers,
        [this, reqData] (const QJsonObject& jsonObj, uint16_t code) {
            ResponseData result;
            result.jsonData = jsonObj;
            result.code = code;

            reqData.callback(result);
        });
}
