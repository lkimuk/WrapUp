set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

file(GLOB SOURCE_FILES *.cpp controller/*.cpp model/*.cpp)

add_subdirectory(${CMAKE_SOURCE_DIR}/resources ${CMAKE_BINARY_DIR}/resources)

qt_add_executable(WrapUp ${SOURCE_FILES} ${QML_RESOURCE_SOURCES})
qt_add_translations(WrapUp TS_FILES ${TS_FILES} LUPDATE_OPTIONS -no-obsolete)

target_include_directories(WrapUp PRIVATE
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
)

target_link_libraries(WrapUp PRIVATE
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Quick
    WrapUpQml
)