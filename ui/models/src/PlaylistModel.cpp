#include <beatvault/ui/PlaylistModel.h>

namespace beatvault::ui {

PlaylistModel::PlaylistModel(QObject *parent)
    : QAbstractListModel(parent)
{
}

int PlaylistModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid())
        return 0;
    return static_cast<int>(m_playlists.size());
}

QVariant PlaylistModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= static_cast<int>(m_playlists.size()))
        return {};

    const Playlist &p = m_playlists[static_cast<size_t>(index.row())];
    switch (role) {
    case IdRole:    return p.id;
    case NameRole:  return p.name;
    case CountRole: return p.trackCount;
    default: break;
    }
    return {};
}

QHash<int, QByteArray> PlaylistModel::roleNames() const
{
    return {
        {IdRole,    "playlistId"},
        {NameRole,  "name"},
        {CountRole, "trackCount"},
    };
}

void PlaylistModel::addPlaylist(const QString &name)
{
    const int row = static_cast<int>(m_playlists.size());
    beginInsertRows({}, row, row);
    m_playlists.push_back({m_nextId++, name, 0});
    endInsertRows();
}

void PlaylistModel::removePlaylist(int row)
{
    if (row < 0 || row >= static_cast<int>(m_playlists.size()))
        return;
    beginRemoveRows({}, row, row);
    m_playlists.erase(m_playlists.begin() + row);
    endRemoveRows();
}

void PlaylistModel::renamePlaylist(int row, const QString &name)
{
    if (row < 0 || row >= static_cast<int>(m_playlists.size()))
        return;
    m_playlists[static_cast<size_t>(row)].name = name;
    emit dataChanged(index(row), index(row), {NameRole});
}

int PlaylistModel::playlistCount() const
{
    return static_cast<int>(m_playlists.size());
}

void PlaylistModel::loadDummyData()
{
    beginResetModel();
    m_playlists.clear();
    m_nextId = 1;
    const char *names[] = {"Favorites", "Warm Up Set", "Main Floor", "Closing", "Tech House", "Melodic"};
    const int counts[]  = {24, 18, 42, 15, 36, 28};
    for (int i = 0; i < 6; ++i) {
        m_playlists.push_back({m_nextId++, QString::fromUtf8(names[i]), counts[i]});
    }
    endResetModel();
}

} // namespace beatvault::ui
