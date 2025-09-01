import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Controls.Material

ApplicationWindow {
    id: aboutWindow
    width: 400
    height: 250
    visible: false
    title: qsTr("About WrapUp")
    modality: Qt.ApplicationModal
    flags: Qt.WindowCloseButtonHint | Qt.CustomizeWindowHint | Qt.Dialog | Qt.WindowTitleHint
    
    property string currentTheme: "dark"
    Material.theme: currentTheme === "dark" ? Material.Dark : Material.Light
    
    Column {
        anchors.centerIn: parent
        spacing: 10
        
        Text {
            text: qsTr("Wrap Up Your Work, Wave Worries Goodbye.")
            font.pointSize: 12
            anchors.horizontalCenter: parent.horizontalCenter
            color: Material.foreground
        }
        
        Text {
            text: qsTr("Version 0.1.0")
            font.pointSize: 10
            anchors.horizontalCenter: parent.horizontalCenter
            color: Material.foreground
        }
        
        Button {
            text: qsTr("Close")
            anchors.horizontalCenter: parent.horizontalCenter
            onClicked: aboutWindow.close()
        }
    }
}