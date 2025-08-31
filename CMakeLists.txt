cmake_minimum_required(VERSION 3.12)

project(WrapUp VERSION 0.1 LANGUAGES CXX)

find_package(QT NAMES Qt6 Qt5)
find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core Quick LinguistTools)

set(TS_FILES ${CMAKE_CURRENT_SOURCE_DIR}/resources/translations/WrapUp_zh_CN.ts)
# set(RC_FILES ${CMAKE_CURRENT_SOURCE_DIR}/resources/resources.qrc)
# set(TRANSLATIONS_FILE translations.qrc)

add_subdirectory(src)