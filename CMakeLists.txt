cmake_minimum_required(VERSION 3.12)

project(WrapUp VERSION 0.1.0 LANGUAGES CXX)

find_package(QT NAMES Qt6 Qt5)
find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core Quick LinguistTools)

add_subdirectory(src)