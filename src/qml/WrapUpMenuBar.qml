import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material

MenuBar {
    id: root

    Menu {
        title: qsTr("File")
        Action {
            text: qsTr("New")
            shortcut: "Ctrl+N"
            onTriggered: {
                languageController.switchLanguage("fr_FR")
            }
        }

        Action {
            text: qsTr("Open File")
        }

        Action {
            text: qsTr("Open Recent")
        }

        MenuSeparator {}

        Action {
            text: qsTr("Save Configuration")
        }

        MenuSeparator {}

        Menu {
            title: qsTr("Preferences")

            Menu {
                title: qsTr("Theme")
                MenuItem {
                    text: qsTr("Dark")
                    onTriggered: mainWindow.currentTheme = "dark"
                }
                MenuItem {
                    text: qsTr("Light")
                    onTriggered: mainWindow.currentTheme = "light"
                }
            }
        }

        MenuSeparator {}

        Action {
            text: qsTr("Exit")
        }
    }

    Menu {
        title: qsTr("Sign")

        Action {
            text: qsTr("Android (AAB)")
        }

        Action {
            text: qsTr("HarmonyOS (HAP)")
        }
    }

    Menu {
        title: qsTr("Tools")

        Action {
            text: qsTr("Package/Unpack")
            onTriggered: currentView = "grid"
        }
    }
    
    Menu {
        title: qsTr("Settings")

        Action {
            text: qsTr("Android")
        }

        Action {
            text: qsTr("HarmonyOS")
        }
    }

    Menu {
        title: qsTr("Help")

        Action {
            text: qsTr("Check for Updates")
        }

        MenuSeparator {}

        Action {
            text: qsTr("&About")
            onTriggered: {
                var factory = Qt.createComponent("WrapUpAbout.qml")
                if (factory.status === Component.Ready) {
                    var aboutWindow = factory.createObject(null, {
                        "currentTheme": mainWindow.currentTheme
                    })
                    aboutWindow.show()
                }
            }
        }
    }
}