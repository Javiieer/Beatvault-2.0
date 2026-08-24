#include <beatvault/ui/QmlModels.h>
#include <beatvault/ui/TrackModel.h>
#include <beatvault/ui/PlaylistModel.h>

#include <QtQml/QQmlEngine>

namespace beatvault::ui {

void registerQmlTypes()
{
    qmlRegisterType<TrackModel>("BeatVault", 1, 0, "TrackModel");
    qmlRegisterType<PlaylistModel>("BeatVault", 1, 0, "PlaylistModel");
}

} // namespace beatvault::ui
