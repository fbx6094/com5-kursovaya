cmake_minimum_required(VERSION 3.19)

project(ScreenStream LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED COMPONENTS Core Gui Widgets Network)

qt_standard_project_setup()

qt_add_executable(ScreenStream_server
    server/main.cpp
    mainwindow.cpp
    mainwindow.h
    mainwindow.ui
    common/protocol.h
)

set_target_properties(ScreenStream_server PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)

target_link_libraries(ScreenStream_server
    PRIVATE
    Qt::Core
    Qt::Gui
    Qt::Widgets
    Qt::Network
)

target_include_directories(ScreenStream_server
    PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
)

qt_add_executable(ScreenStream_client
    client/main.cpp
    client/clientwindow.cpp
    client/clientwindow.h
    common/protocol.h
)

set_target_properties(ScreenStream_server ScreenStream_client PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)

target_link_libraries(ScreenStream_client
    PRIVATE
    Qt::Core
    Qt::Gui
    Qt::Network
    Qt::Widgets
)

target_include_directories(ScreenStream_client
    PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
)