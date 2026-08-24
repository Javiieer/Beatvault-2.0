#pragma once

#include <array>
#include <chrono>
#include <cstdint>
#include <optional>
#include <string>
#include <vector>

namespace beatvault::core {

using SampleRate = std::uint32_t;
using BPM = double;
using Duration = std::chrono::duration<double>;
using ChannelCount = std::uint16_t;
using FrameCount = std::uint64_t;

struct AudioFormat {
    SampleRate sampleRate {0};
    ChannelCount channels {0};
    std::string codec;
};

enum class KeyRoot : std::uint8_t {
    C,
    CSharp,
    D,
    DSharp,
    E,
    F,
    FSharp,
    G,
    GSharp,
    A,
    ASharp,
    B,
    Unknown
};

enum class Scale : std::uint8_t {
    Major,
    Minor,
    Unknown
};

struct MusicalKey {
    KeyRoot root {KeyRoot::Unknown};
    Scale scale {Scale::Unknown};
    double confidence {0.0};
    std::string rawKey;

    [[nodiscard]] std::string displayName() const {
        static constexpr std::array<const char*, 13> names {
            "C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B", "Unknown"
        };
        const auto index = static_cast<std::size_t>(root);
        const std::string scaleName = scale == Scale::Major ? "Major" : scale == Scale::Minor ? "Minor" : "Unknown";
        return std::string(names[index]) + " " + scaleName;
    }

    [[nodiscard]] std::string camelot() const {
        if (root == KeyRoot::Unknown || scale == Scale::Unknown) {
            return {};
        }

        static constexpr std::array<const char*, 12> majorMap {"8B", "3B", "10B", "5B", "12B", "7B", "2B", "9B", "4B", "11B", "6B", "1B"};
        static constexpr std::array<const char*, 12> minorMap {"5A", "12A", "7A", "2A", "9A", "4A", "11A", "6A", "1A", "8A", "3A", "10A"};
        const auto index = static_cast<std::size_t>(root);
        return scale == Scale::Major ? majorMap[index] : minorMap[index];
    }
};

struct TimeRange {
    Duration start {0.0};
    Duration end {0.0};
};

using BeatPositions = std::vector<Duration>;

} // namespace beatvault::core
