#include <beatvault/ui/TrackModel.h>

namespace beatvault::ui {

TrackModel::TrackModel(QObject *parent)
    : QAbstractTableModel(parent)
{
}

int TrackModel::rowCount(const QModelIndex &parent) const
{
    if (parent.isValid())
        return 0;
    return static_cast<int>(m_tracks.size());
}

int TrackModel::columnCount(const QModelIndex &parent) const
{
    if (parent.isValid())
        return 0;
    return ColCount;
}

QVariant TrackModel::data(const QModelIndex &index, int role) const
{
    if (!index.isValid() || index.row() >= static_cast<int>(m_tracks.size()))
        return {};

    const Track &t = m_tracks[static_cast<size_t>(index.row())];

    if (role == Qt::DisplayRole || role == Qt::EditRole) {
        switch (index.column()) {
        case ColId:       return t.id;
        case ColArtist:   return t.artist;
        case ColTitle:    return t.title;
        case ColAlbum:    return t.album;
        case ColBpm:      return t.bpm > 0 ? QString::number(t.bpm, 'f', 1) : QString("—");
        case ColKey:      return t.key.isEmpty() ? QString("—") : t.key;
        case ColDuration: return formatDuration(t.durationSecs);
        case ColPath:     return t.path;
        case ColAnalyzed: return t.analyzed;
        default: break;
        }
    }

    switch (role) {
    case IdRole:       return t.id;
    case ArtistRole:   return t.artist;
    case TitleRole:    return t.title;
    case AlbumRole:    return t.album;
    case BpmRole:      return t.bpm;
    case KeyRole:      return t.key;
    case DurationRole: return t.durationSecs;
    case PathRole:     return t.path;
    case AnalyzedRole: return t.analyzed;
    default: break;
    }

    return {};
}

QVariant TrackModel::headerData(int section, Qt::Orientation orientation, int role) const
{
    if (role != Qt::DisplayRole)
        return {};

    if (orientation == Qt::Horizontal) {
        switch (section) {
        case ColId:       return "ID";
        case ColArtist:   return "Artist";
        case ColTitle:    return "Title";
        case ColAlbum:    return "Album";
        case ColBpm:      return "BPM";
        case ColKey:      return "Key";
        case ColDuration: return "Duration";
        case ColPath:     return "Path";
        case ColAnalyzed: return "Analyzed";
        default: break;
        }
    }

    return {};
}

QHash<int, QByteArray> TrackModel::roleNames() const
{
    return {
        {IdRole,       "trackId"},
        {ArtistRole,   "artist"},
        {TitleRole,    "title"},
        {AlbumRole,    "album"},
        {BpmRole,      "bpm"},
        {KeyRole,      "key"},
        {DurationRole, "duration"},
        {PathRole,     "path"},
        {AnalyzedRole, "analyzed"},
    };
}

void TrackModel::addTrack(const QString &artist, const QString &title,
                           const QString &album, float bpm,
                           const QString &key, int durationSecs,
                           const QString &path)
{
    const int row = static_cast<int>(m_tracks.size());
    beginInsertRows({}, row, row);
    m_tracks.push_back({m_nextId++, artist, title, album, bpm, key, durationSecs, path, false});
    endInsertRows();
}

void TrackModel::removeTrack(int row)
{
    if (row < 0 || row >= static_cast<int>(m_tracks.size()))
        return;
    beginRemoveRows({}, row, row);
    m_tracks.erase(m_tracks.begin() + row);
    endRemoveRows();
}

void TrackModel::updateTrack(int row, const QString &field, const QVariant &value)
{
    if (row < 0 || row >= static_cast<int>(m_tracks.size()))
        return;

    Track &t = m_tracks[static_cast<size_t>(row)];

    if (field == "artist")       t.artist   = value.toString();
    else if (field == "title")   t.title    = value.toString();
    else if (field == "album")   t.album    = value.toString();
    else if (field == "bpm")     t.bpm      = value.toFloat();
    else if (field == "key")     t.key      = value.toString();
    else if (field == "analyzed") t.analyzed = value.toBool();
    else return;

    emit dataChanged(index(row, 0), index(row, ColCount - 1));
}

QVariantMap TrackModel::getTrack(int row) const
{
    if (row < 0 || row >= static_cast<int>(m_tracks.size()))
        return {};

    const Track &t = m_tracks[static_cast<size_t>(row)];
    return {
        {"id",       t.id},
        {"artist",   t.artist},
        {"title",    t.title},
        {"album",    t.album},
        {"bpm",      t.bpm},
        {"key",      t.key},
        {"duration", t.durationSecs},
        {"path",     t.path},
        {"analyzed", t.analyzed},
    };
}

void TrackModel::clear()
{
    if (m_tracks.empty())
        return;
    beginResetModel();
    m_tracks.clear();
    endResetModel();
}

int TrackModel::trackCount() const
{
    return static_cast<int>(m_tracks.size());
}

QString TrackModel::formatDuration(int secs)
{
    if (secs <= 0)
        return "0:00";
    const int m = secs / 60;
    const int s = secs % 60;
    return QString("%1:%2").arg(m).arg(s, 2, 10, QChar('0'));
}

void TrackModel::loadDummyData()
{
    beginResetModel();
    m_tracks.clear();
    m_nextId = 1;

    const struct {
        const char *artist;
        const char *title;
        const char *album;
        float bpm;
        const char *key;
        int dur;
    } dummy[] = {
        {"Daft Punk",      "Around the World",    "Homework",              121.0f, "8A",  7*60+27},
        {"Chemical Bros",  "Block Rockin' Beats",  "Dig Your Own Hole",    131.0f, "7B",  5*60+1 },
        {"Underworld",     "Born Slippy",          "Second Toughest",      140.0f, "11B", 5*60+1 },
        {"The Prodigy",    "Firestarter",           "Music For The Jilted", 138.0f, "5A",  4*60+26},
        {"Aphex Twin",     "Windowlicker",          "Windowlicker EP",      107.0f, "3A",  6*60+17},
        {"Boards of Canada","Music Is Math",        "Geogaddi",              99.0f, "10A", 5*60+24},
        {"Orbital",        "Halcyon + On + On",    "Brown Album",           137.0f, "4A",  9*60+21},
        {"Massive Attack", "Teardrop",             "Mezzanine",             87.0f, "8B",  5*60+29},
        {"Portishead",     "Glory Box",            "Dummy",                 84.0f, "1A",  5*60+6 },
        {"Moby",           "Porcelain",            "Play",                  80.0f, "5A",  4*60+1 },
        {"Fatboy Slim",    "Praise You",           "You've Come A Long Way",123.0f,"9A",  3*60+39},
        {"Leftfield",      "Phat Planet",          "Rhythm and Stealth",   130.0f, "6B",  7*60+3 },
        {"Sasha",          "Xpander",              "Xpander EP",            135.0f, "2A",  8*60+42},
        {"John Digweed",   "Heaven Scent",         "Various",              132.0f, "11A", 7*60+20},
        {"Carl Cox",       "I Want You",           "At the End of the Eve.",128.0f, "4B",  6*60+55},
    };

    for (const auto &d : dummy) {
        m_tracks.push_back({
            m_nextId++,
            QString::fromUtf8(d.artist),
            QString::fromUtf8(d.title),
            QString::fromUtf8(d.album),
            d.bpm,
            QString::fromUtf8(d.key),
            d.dur,
            QString("/music/%1 - %2.flac").arg(d.artist, d.title),
            true
        });
    }

    endResetModel();
}

} // namespace beatvault::ui
