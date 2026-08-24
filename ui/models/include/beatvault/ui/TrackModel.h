#pragma once

#include <QAbstractTableModel>
#include <QString>
#include <QVariant>
#include <vector>

namespace beatvault::ui {

/// QAbstractTableModel that exposes a list of tracks to QML.
class TrackModel : public QAbstractTableModel
{
    Q_OBJECT

public:
    enum Column {
        ColId       = 0,
        ColArtist   = 1,
        ColTitle    = 2,
        ColAlbum    = 3,
        ColBpm      = 4,
        ColKey      = 5,
        ColDuration = 6,
        ColPath     = 7,
        ColAnalyzed = 8,
        ColCount
    };
    Q_ENUM(Column)

    enum Role {
        IdRole       = Qt::UserRole + 1,
        ArtistRole,
        TitleRole,
        AlbumRole,
        BpmRole,
        KeyRole,
        DurationRole,
        PathRole,
        AnalyzedRole
    };
    Q_ENUM(Role)

    explicit TrackModel(QObject *parent = nullptr);

    // QAbstractTableModel interface
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    int columnCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QVariant headerData(int section, Qt::Orientation orientation, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;

    // QML-invokable API
    Q_INVOKABLE void addTrack(const QString &artist, const QString &title,
                               const QString &album, float bpm,
                               const QString &key, int durationSecs,
                               const QString &path);
    Q_INVOKABLE void removeTrack(int row);
    Q_INVOKABLE void updateTrack(int row, const QString &field, const QVariant &value);
    Q_INVOKABLE QVariantMap getTrack(int row) const;
    Q_INVOKABLE void clear();
    Q_INVOKABLE int trackCount() const;

    // Bulk load helper
    void loadDummyData();

private:
    struct Track {
        int       id{0};
        QString   artist;
        QString   title;
        QString   album;
        float     bpm{0.0f};
        QString   key;
        int       durationSecs{0};
        QString   path;
        bool      analyzed{false};
    };

    std::vector<Track> m_tracks;
    int m_nextId{1};

    static QString formatDuration(int secs);
};

} // namespace beatvault::ui
