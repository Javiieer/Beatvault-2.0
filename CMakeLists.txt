cmake_minimum_required(VERSION 3.21)

project(BeatVault
    VERSION 2.0.0
    DESCRIPTION "Professional DJ Music Library & Audio Analysis Platform"
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# Options
option(BEATVAULT_BUILD_APP "Build the Qt6/QML application" ON)
option(BEATVAULT_BUILD_TESTS "Build unit tests" ON)

# Find Qt6
if(BEATVAULT_BUILD_APP)
    find_package(Qt6 6.5 REQUIRED COMPONENTS Core Gui Quick QuickControls2)
    qt_standard_project_setup(REQUIRES 6.5)
endif()

# UI module (models + QML)
if(BEATVAULT_BUILD_APP)
    add_subdirectory(ui)
    add_subdirectory(apps/beatvault)
endif()
