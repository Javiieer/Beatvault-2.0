set(BEATVAULT_UI_DIR ${CMAKE_CURRENT_SOURCE_DIR}/../../ui)

qt_standard_project_setup()

qt_add_executable(beatvault
    MANUAL_FINALIZATION
    main.cpp
    ${BEATVAULT_UI_DIR}/qml/resources.qrc
)

set_target_properties(beatvault PROPERTIES AUTORCC ON)

target_link_libraries(beatvault
    PRIVATE
        Qt6::Core
        Qt6::Gui
        Qt6::Quick
        beatvault_analysis
        beatvault_audio
        beatvault_core
        beatvault_database
        beatvault_diagnostics
        beatvault_filesystem
        beatvault_jobs
        beatvault_metadata
        beatvault_settings
        beatvault_ui_models
)

qt_finalize_executable(beatvault)
