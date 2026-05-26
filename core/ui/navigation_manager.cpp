#include "navigation_manager.h"

NavigationManager::NavigationManager(QObject *parent)
    : QObject{parent}
{}

void NavigationManager::goTo(const QString &pageId)
{
    emit navigateTo(pageId);
}

void NavigationManager::goBack()
{
    emit navigateBack();
}
