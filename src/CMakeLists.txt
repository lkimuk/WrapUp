set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

file(GLOB SOURCE_FILES *.cpp controller/*.cpp model/*.cpp)
file(GLOB QML_FILES ${CMAKE_SOURCE_DIR}/resources/qml/*.qml)

list(TRANSFORM QML_FILES REPLACE "${CMAKE_SOURCE_DIR}/resources/qml/" "" OUTPUT_VARIABLE QML_FILE_NAMES)

# foreach(qml_file ${QML_FILES})
#     get_filename_component(qml_name ${qml_file} NAME)
#     message(STATUS "qml_file: ${qml_file} qml_name: ${qml_name}")
#     set_source_files_properties(${qml_file} PROPERTIES
#         QT_RESOURCE_ALIAS "${qml_name}"
#     )
# endforeach()

message(STATUS "QML_FILES: ${QML_FILES}")
message(STATUS "QML_FILE_NAMES: ${QML_FILE_NAMES}")

qt_add_executable(WrapUp ${SOURCE_FILES})
set_source_files_properties(${QML_FILES} PROPERTIES
    QT_RESOURCE_ALIAS ${QML_FILE_NAMES}
)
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