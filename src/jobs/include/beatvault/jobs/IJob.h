#pragma once

#include "beatvault/core/Error.h"

#include <cstdint>
#include <optional>
#include <string>

namespace beatvault::jobs {

enum class JobState : std::uint8_t {
    Pending,
    Running,
    Completed,
    Failed,
    Cancelled,
    Paused
};

enum class JobPriority : std::uint8_t {
    High,
    Normal,
    Low
};

class IJob {
public:
    virtual ~IJob() = default;

    [[nodiscard]] virtual std::string id() const = 0;
    [[nodiscard]] virtual std::string name() const = 0;
    [[nodiscard]] virtual JobPriority priority() const = 0;
    [[nodiscard]] virtual JobState state() const = 0;
    [[nodiscard]] virtual std::optional<beatvault::core::Error> lastError() const = 0;
    virtual void execute() = 0;
    virtual void cancel() = 0;
};

} // namespace beatvault::jobs
