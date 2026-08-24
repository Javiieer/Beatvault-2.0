#pragma once

#include "beatvault/core/Error.h"
#include "beatvault/core/Types.h"

#include <filesystem>
#include <optional>
#include <string>

namespace beatvault::metadata {

struct TrackMetadata {
    std::string title;
    std::string artist;
    std::string album;
    std::string genre;
    std::optional<int> year;
    std::optional<beatvault::core::Duration> duration;
    std::optional<beatvault::core::SampleRate> sampleRate;
};

class IMetadataReader {
public:
    virtual ~IMetadataReader() = default;

    [[nodiscard]] virtual std::optional<TrackMetadata> read(const std::filesystem::path& filePath) = 0;
    [[nodiscard]] virtual std::optional<beatvault::core::Error> lastError() const = 0;
};

} // namespace beatvault::metadata
