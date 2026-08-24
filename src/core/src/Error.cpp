#include "beatvault/core/Error.h"
#include "Timestamp.h"

#include <sstream>

namespace beatvault::core {

Error::Error(ErrorCode code, ErrorContext context)
    : m_code(code)
    , m_context(std::move(context)) {
    if (m_context.timestamp.empty()) {
        m_context.timestamp = currentTimestamp();
    }
}

ErrorCode Error::code() const noexcept {
    return m_code;
}

const ErrorContext& Error::context() const noexcept {
    return m_context;
}

bool Error::hasError() const noexcept {
    return m_code != ErrorCode::None;
}

std::string Error::toString() const {
    std::ostringstream stream;
    stream << '[' << m_context.timestamp << "] [" << m_context.module << "] [" << beatvault::core::toString(m_code)
           << "] " << m_context.operation << ": " << m_context.message;
    return stream.str();
}

std::string toString(ErrorCode code) {
    switch (code) {
    case ErrorCode::None:
        return "None";
    case ErrorCode::InvalidArgument:
        return "InvalidArgument";
    case ErrorCode::NotFound:
        return "NotFound";
    case ErrorCode::UnsupportedFormat:
        return "UnsupportedFormat";
    case ErrorCode::IOError:
        return "IOError";
    case ErrorCode::DatabaseError:
        return "DatabaseError";
    case ErrorCode::DecodeError:
        return "DecodeError";
    case ErrorCode::AnalysisError:
        return "AnalysisError";
    case ErrorCode::ConfigurationError:
        return "ConfigurationError";
    case ErrorCode::Unknown:
        return "Unknown";
    }
    return "Unknown";
}

} // namespace beatvault::core
