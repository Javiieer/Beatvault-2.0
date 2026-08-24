cmake_minimum_required(VERSION 3.21)

find_package(Qt6 6.5 REQUIRED COMPONENTS Core Gui Quick QuickControls2)

qt_add_executable(beatvault
    main.cpp
)

target_link_libraries(beatvault
    PRIVATE
        Qt6::Core
        Qt6::Gui
        Qt6::Quick
        Qt6::QuickControls2
        beatvault_ui
)

qt_import_qml_plugins(beatvault)

# On macOS, make it a bundle; on Windows, suppress console
set_target_properties(beatvault PROPERTIES
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)
