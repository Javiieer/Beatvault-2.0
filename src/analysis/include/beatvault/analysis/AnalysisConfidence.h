#pragma once

namespace beatvault::analysis {

struct AnalysisConfidence {
    double bpmConfidence {0.0};
    double keyConfidence {0.0};
    double beatConfidence {0.0};
    double beatgridConfidence {0.0};
    double fingerprintConfidence {0.0};

    [[nodiscard]] double overall() const {
        return (bpmConfidence + keyConfidence + beatConfidence + beatgridConfidence + fingerprintConfidence) / 5.0;
    }
};

} // namespace beatvault::analysis
