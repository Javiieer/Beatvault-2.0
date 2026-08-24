#pragma once

#include "beatvault/analysis/AnalysisConfidence.h"
#include "beatvault/core/Types.h"

#include <filesystem>
#include <optional>
#include <string>

namespace beatvault::analysis {

struct BpmReading {
    beatvault::core::BPM rawBpm {0.0};
    beatvault::core::BPM normalizedBpm {0.0};
    double tempoStability {0.0};
    std::string analysisMethod;
};

struct KeyReading {
    beatvault::core::MusicalKey key;
    std::string analyzer;
};

struct AnalysisResult {
    std::filesystem::path sourceFile;
    std::optional<BpmReading> bpm;
    std::optional<KeyReading> key;
    beatvault::core::BeatPositions beats;
    AnalysisConfidence confidence;
};

} // namespace beatvault::analysis
