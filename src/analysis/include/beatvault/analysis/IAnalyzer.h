#pragma once

#include "beatvault/analysis/AnalysisResult.h"
#include "beatvault/core/Error.h"

#include <filesystem>
#include <optional>
#include <string>

namespace beatvault::analysis {

class IAnalyzer {
public:
    virtual ~IAnalyzer() = default;

    [[nodiscard]] virtual std::string name() const = 0;
    [[nodiscard]] virtual std::optional<AnalysisResult> analyze(const std::filesystem::path& filePath) = 0;
    [[nodiscard]] virtual std::optional<beatvault::core::Error> lastError() const = 0;
};

} // namespace beatvault::analysis
