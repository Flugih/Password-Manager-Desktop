#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickWindow>
#include <dwmapi.h>
#include <QNetworkInformation>

#include "core/ui/ui_state_manager.h"

#ifdef Q_OS_WIN
#include <windows.h>
#endif

void checkNetwork(UIStateManager* _UIStateManager, QNetworkInformation::Reachability reachability);

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("PasswordManager", "Main");

    auto _UIStateManager = engine.singletonInstance<UIStateManager*>("PasswordManager.CoreUI", "UIStateManager");

    if (QNetworkInformation::loadBackendByFeatures(QNetworkInformation::Feature::Reachability))
    {
        auto netInfo = QNetworkInformation::instance();

        checkNetwork(_UIStateManager, netInfo->reachability());
        QObject::connect(netInfo, &QNetworkInformation::reachabilityChanged,
                         &app, [=] (QNetworkInformation::Reachability reachability) {
                             checkNetwork(_UIStateManager, reachability);
                         });
    }

    return app.exec();
}

void checkNetwork(UIStateManager* _UIStateManager, QNetworkInformation::Reachability reachability) {
    if (reachability == QNetworkInformation::Reachability::Online)
    {
        _UIStateManager->setNetworkStatus(true);
    }
    else
    {
        _UIStateManager->setNetworkStatus(false);
    }
}
