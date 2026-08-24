#pragma once

#include "beatvault/core/Error.h"

#include <filesystem>
#include <optional>
#include <string>
#include <string_view>
#include <unordered_map>
#include <vector>

namespace beatvault::database {

using QueryRow = std::unordered_map<std::string, std::string>;
using QueryResult = std::vector<QueryRow>;
using QueryParameters = std::vector<std::string>;

// Planned SQLite schema foundations:
// tracks(id, title, artist, album, bpm, key, analysis_status)
// files(id, track_id, absolute_path, file_size, modified_time, partial_hash)
// analysis(id, track_id, analyzer, analyzer_version, algorithm_version, timestamp)
class IDatabase {
public:
    virtual ~IDatabase() = default;

    [[nodiscard]] virtual bool initialize(const std::filesystem::path& databasePath) = 0;
    [[nodiscard]] virtual std::optional<QueryResult> query(std::string_view sql, const QueryParameters& parameters = {}) = 0;
    [[nodiscard]] virtual bool insert(std::string_view table, const QueryRow& values) = 0;
    [[nodiscard]] virtual bool update(std::string_view table, const QueryRow& values, const QueryRow& filters) = 0;
    [[nodiscard]] virtual std::optional<beatvault::core::Error> lastError() const = 0;
};

} // namespace beatvault::database
