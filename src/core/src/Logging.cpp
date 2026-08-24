#include "beatvault/core/Logging.h"

#include "Timestamp.h"

namespace beatvault::core {

Logger& Logger::instance() {
    static Logger logger;
    return logger;
}

void Logger::initialize(const std::filesystem::path& filePath) {
    std::scoped_lock lock(m_mutex);
    if (m_stream.is_open()) {
        m_stream.flush();
        m_stream.close();
    }

    m_logFilePath = filePath;
    m_stream.open(filePath, std::ios::app);
    m_stream << '[' << currentTimestamp() << "] [INFO] [core] Logger initialized\n";
    m_stream.flush();
}

void Logger::log(LogLevel level, std::string_view module, std::string_view message) {
    std::scoped_lock lock(m_mutex);
    if (!m_logFilePath.has_value() || !m_stream.is_open()) {
        return;
    }

    m_stream << '[' << currentTimestamp() << "] [" << toString(level) << "] [" << module << "] " << message << '\n';
    m_stream.flush();
}

void Logger::shutdown() {
    std::scoped_lock lock(m_mutex);
    if (!m_logFilePath.has_value() || !m_stream.is_open()) {
        return;
    }

    m_stream << '[' << currentTimestamp() << "] [INFO] [core] Logger shutdown\n";
    m_stream.flush();
    m_stream.close();
    m_logFilePath.reset();
}

std::optional<std::filesystem::path> Logger::logFilePath() const {
    std::scoped_lock lock(m_mutex);
    return m_logFilePath;
}

std::string toString(LogLevel level) {
    switch (level) {
    case LogLevel::Debug:
        return "DEBUG";
    case LogLevel::Info:
        return "INFO";
    case LogLevel::Warn:
        return "WARN";
    case LogLevel::Error:
        return "ERROR";
    case LogLevel::Critical:
        return "CRITICAL";
    }
    return "INFO";
}

} // namespace beatvault::core
