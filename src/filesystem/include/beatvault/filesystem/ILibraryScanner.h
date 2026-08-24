#pragma once

#include "beatvault/core/Error.h"

#include <filesystem>
#include <optional>
#include <string>
#include <vector>

namespace beatvault::filesystem {

struct ScanOptions {
    bool recursive {true};
    std::vector<std::string> extensions {".mp3", ".wav", ".flac", ".aac", ".m4a", ".ogg"};
};

struct DiscoveredFile {
    std::filesystem::path path;
    std::uintmax_t size {0};
    std::filesystem::file_time_type modifiedAt {};
};

class ILibraryScanner {
public:
    virtual ~ILibraryScanner() = default;

    [[nodiscard]] virtual std::vector<DiscoveredFile> discover(const std::vector<std::filesystem::path>& roots, const ScanOptions& options) = 0;
    [[nodiscard]] virtual std::optional<beatvault::core::Error> lastError() const = 0;
};

} // namespace beatvault::filesystem
