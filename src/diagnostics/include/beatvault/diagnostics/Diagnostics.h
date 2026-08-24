#pragma once

#include <cstddef>

namespace beatvault::diagnostics {

struct DiagnosticsSnapshot {
    std::size_t tracks {0};
    std::size_t analyzed {0};
    std::size_t pending {0};
    std::size_t failed {0};
    std::size_t lowConfidence {0};
    std::size_t duplicates {0};
    std::size_t missingFiles {0};
    std::size_t corruptedFiles {0};
};

} // namespace beatvault::diagnostics
