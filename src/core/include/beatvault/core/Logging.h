#pragma once

#include <filesystem>
#include <fstream>
#include <mutex>
#include <optional>
#include <string>

namespace beatvault::core {

enum class LogLevel {
    Debug,
    Info,
    Warn,
    Error,
    Critical
};

class Logger {
public:
    static Logger& instance();

    void initialize(const std::filesystem::path& filePath);
    void log(LogLevel level, std::string_view module, std::string_view message);
    void shutdown();

    [[nodiscard]] std::optional<std::filesystem::path> logFilePath() const;

private:
    Logger() = default;

    mutable std::mutex m_mutex;
    std::ofstream m_stream;
    std::optional<std::filesystem::path> m_logFilePath;
};

[[nodiscard]] std::string toString(LogLevel level);

} // namespace beatvault::core
