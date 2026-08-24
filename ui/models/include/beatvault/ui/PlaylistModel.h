#pragma once

#include <QAbstractListModel>
#include <QString>
#include <vector>

namespace beatvault::ui {

/// Simple list model for playlists.
class PlaylistModel : public QAbstractListModel
{
    Q_OBJECT

public:
    enum Role {
        IdRole   = Qt::UserRole + 1,
        NameRole,
        CountRole
    };
    Q_ENUM(Role)

    explicit PlaylistModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    Q_INVOKABLE void addPlaylist(const QString &name);
    Q_INVOKABLE void removePlaylist(int row);
    Q_INVOKABLE void renamePlaylist(int row, const QString &name);
    Q_INVOKABLE int playlistCount() const;

    void loadDummyData();

private:
    struct Playlist {
        int     id{0};
        QString name;
        int     trackCount{0};
    };

    std::vector<Playlist> m_playlists;
    int m_nextId{1};
};

} // namespace beatvault::ui
