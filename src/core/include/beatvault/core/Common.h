#pragma once

#include <cstdint>
#include <string_view>

#define BEATVAULT_UNUSED(x) (void)(x)

namespace beatvault::core {

inline constexpr std::string_view kApplicationName = "BeatVault 2.0";
inline constexpr std::uint32_t kApiVersion = 1;

} // namespace beatvault::core
