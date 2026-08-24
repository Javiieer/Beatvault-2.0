find_package(Qt6 6.5 REQUIRED COMPONENTS Core Qml)

set(MODELS_SOURCES
    src/TrackModel.cpp
    src/PlaylistModel.cpp
    src/QmlModels.cpp
)

set(MODELS_HEADERS
    include/beatvault/ui/TrackModel.h
    include/beatvault/ui/PlaylistModel.h
    include/beatvault/ui/QmlModels.h
)

add_library(beatvault_models STATIC
    ${MODELS_SOURCES}
    ${MODELS_HEADERS}
)

target_include_directories(beatvault_models
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/include
)

target_link_libraries(beatvault_models
    PUBLIC
        Qt6::Core
        Qt6::Qml
)

target_compile_features(beatvault_models PUBLIC cxx_std_20)
