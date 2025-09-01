import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

ApplicationWindow {
    id: mainWindow
    width: 800
    height: 600
    visible: true
    title: qsTr("WrapUp")

    property string currentView: "null"
    property string currentTheme: "dark"
    Material.theme: currentTheme === "dark" ? Material.Dark : Material.Light
    
    SystemPalette { id: findexPalette; colorGroup: SystemPalette.Active }

    menuBar: WrapUpMenuBar {}

    Loader {
        id: viewLoader
        Layout.fillWidth: true
        Layout.fillHeight: true

        source: "WrapUpConfigurationView.qml"
        // sourceComponent: configurationView
    }

    WrapUpConfigurationView {
        id: configurationView
    }
}