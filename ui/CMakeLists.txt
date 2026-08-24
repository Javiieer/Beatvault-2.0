add_subdirectory(models)

# Collect all QML files
file(GLOB_RECURSE QML_FILES
    "${CMAKE_CURRENT_SOURCE_DIR}/qml/*.qml"
    "${CMAKE_CURRENT_SOURCE_DIR}/qml/*.js"
)

# QML module
qt_add_qml_module(beatvault_ui
    URI BeatVault
    VERSION 1.0
    QML_FILES ${QML_FILES}
    RESOURCE_PREFIX /
    OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/BeatVault
)

target_link_libraries(beatvault_ui
    PUBLIC
        Qt6::Core
        Qt6::Gui
        Qt6::Quick
        Qt6::QuickControls2
        beatvault_models
)
