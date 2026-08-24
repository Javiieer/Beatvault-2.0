#pragma once

#include "beatvault/core/Error.h"
#include "beatvault/core/Types.h"

#include <filesystem>
#include <optional>
#include <vector>

namespace beatvault::audio {

struct DecodedAudio {
    beatvault::core::AudioFormat format;
    std::vector<float> interleavedSamples;
};

class IAudioDecoder {
public:
    virtual ~IAudioDecoder() = default;

    [[nodiscard]] virtual std::vector<std::string> supportedFormats() const = 0;
    [[nodiscard]] virtual std::optional<DecodedAudio> decode(const std::filesystem::path& filePath) = 0;
    [[nodiscard]] virtual beatvault::core::SampleRate sampleRate() const = 0;
    [[nodiscard]] virtual beatvault::core::AudioFormat format() const = 0;
    [[nodiscard]] virtual std::optional<beatvault::core::Error> lastError() const = 0;
};

} // namespace beatvault::audio
