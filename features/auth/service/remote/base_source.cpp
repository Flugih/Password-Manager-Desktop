#include "base_source.h"

BaseSource::BaseSource(QObject *parent, const QString &link)
    : QObject{parent},
    _link(link)
{}
