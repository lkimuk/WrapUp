file(GLOB QML_FILES RELATIVE ${CMAKE_CURRENT_SOURCE_DIR} qml/*.qml)

message(STATUS "QML_FILES: ${QML_FILES}")

# 创建 QML 模块，但不生成独立的库
qt_add_qml_module(WrapUpQml
    URI "com.cppmore.wrapup"
    VERSION 1.0
    QML_FILES ${QML_FILES}
)

# 将生成的资源文件添加到主项目的源文件中
get_target_property(QML_MODULE_SOURCES WrapUpQml SOURCES)

# 将资源文件传递给父作用域，以便主项目可以使用
set(QML_RESOURCE_SOURCES ${QML_MODULE_SOURCES} PARENT_SCOPE)

message(STATUS "QML_RESOURCE_SOURCES: ${QML_RESOURCE_SOURCES}")