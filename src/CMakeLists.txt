set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

set(TS_FILES ${CMAKE_SOURCE_DIR}/resources/translations/WrapUp_zh_CN.ts)

file(GLOB SOURCE_FILES *.cpp controller/*.cpp model/*.cpp)
file(GLOB QML_FILES RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} qml/*.qml)

message(STATUS "QML_FILES: ${QML_FILES}")

qt_add_executable(WrapUp ${SOURCE_FILES})
qt_add_qml_module(WrapUp URI "com.cppmore.wrapup" VERSION 1.0 QML_FILES ${QML_FILES})
qt_add_translations(WrapUp TS_FILES ${TS_FILES} LUPDATE_OPTIONS -no-obsolete)

target_include_directories(WrapUp PRIVATE
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

target_link_libraries(WrapUp PRIVATE
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Quick
)