#pragma once

#include <string>

namespace beatvault::core {

enum class ErrorCode {
    None,
    InvalidArgument,
    NotFound,
    UnsupportedFormat,
    IOError,
    DatabaseError,
    DecodeError,
    AnalysisError,
    ConfigurationError,
    Unknown
};

struct ErrorContext {
    std::string module;
    std::string file;
    std::string operation;
    std::string message;
    std::string timestamp;
};

class Error {
public:
    Error() = default;
    Error(ErrorCode code, ErrorContext context);

    [[nodiscard]] ErrorCode code() const noexcept;
    [[nodiscard]] const ErrorContext& context() const noexcept;
    [[nodiscard]] bool hasError() const noexcept;
    [[nodiscard]] std::string toString() const;

private:
    ErrorCode m_code {ErrorCode::None};
    ErrorContext m_context {};
};

[[nodiscard]] std::string toString(ErrorCode code);

} // namespace beatvault::core
