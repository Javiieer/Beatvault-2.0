#pragma once

#include <filesystem>
#include <string>
#include <vector>

namespace beatvault::settings {

struct Settings {
    std::filesystem::path databasePath {"beatvault.db"};
    std::filesystem::path logPath {"beatvault.log"};
    std::vector<std::filesystem::path> libraryRoots;
    bool scanOnLaunch {false};
    bool recursiveScanning {true};
    std::string theme {"dark"};
};

} // namespace beatvault::settings
