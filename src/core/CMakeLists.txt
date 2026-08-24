add_library(beatvault_core
    src/Error.cpp
    src/Logging.cpp
)

target_include_directories(beatvault_core
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/include
)

target_link_libraries(beatvault_core
    PUBLIC beatvault_warnings
)
