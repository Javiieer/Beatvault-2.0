cmake_minimum_required(VERSION 3.24)

project(BeatVault VERSION 2.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

option(BEATVAULT_BUILD_APP "Build the Qt/QML desktop application" ON)
option(BEATVAULT_BUILD_TESTS "Build BeatVault tests" ON)
set(BEATVAULT_QT_MINIMUM_VERSION "6.5" CACHE STRING "Minimum supported Qt version")

include(CTest)

add_library(beatvault_warnings INTERFACE)
target_compile_options(beatvault_warnings INTERFACE
    $<$<CXX_COMPILER_ID:MSVC>:/W4 /permissive->
    $<$<NOT:$<CXX_COMPILER_ID:MSVC>>:-Wall -Wextra -Wpedantic>
)

add_subdirectory(third_party)
add_subdirectory(src)
add_subdirectory(ui)

if(BEATVAULT_BUILD_APP)
    find_package(Qt6 ${BEATVAULT_QT_MINIMUM_VERSION} REQUIRED COMPONENTS Core Gui Quick)
    add_subdirectory(apps)
endif()

if(BUILD_TESTING AND BEATVAULT_BUILD_TESTS)
    add_subdirectory(tests)
endif()
