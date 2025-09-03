import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Dialogs
import QtQuick.Layouts

ScrollView {
    id: root
    anchors.fill: parent
    padding: 25

    ColumnLayout {
        width: Math.max(implicitWidth, root.availableWidth)
        spacing: 16

        Label {
            text: "Configuration"
            font.pixelSize: 14
            Layout.alignment: Qt.AlignHCenter
        }

        GroupBox {
            title: "Signing Type"
            Layout.fillWidth: true

            RowLayout {
                spacing: 20

                RadioButton {
                    id: androidRadio
                    text: "Android"
                    checked: true
                    onClicked: gbHapTools.visible = false
                }

                RadioButton {
                    id: harmonyRadio
                    text: "HarmonyOS"
                    onClicked: gbHapTools.visible = true
                }
            }
        }

        GroupBox {
            title: "Keystore / Certificate"
            Layout.fillWidth: true

            ColumnLayout {
                width: parent.width

                // Keystore
                RowLayout {
                    width: parent.width

                    Label {
                        text: qsTr("Keystore")
                        Layout.minimumWidth: 110
                    }

                    TextField {
                        id: keyPath
                        placeholderText: "Select keystore or certificate path..."
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Browse"
                        onClicked: {
                            // TODO: file dialog binding
                        }
                    }
                }

                // Keystore password
                RowLayout {
                    width: parent.width

                    Label {
                        text: qsTr("Keystore Password")
                        Layout.minimumWidth: 110
                    }

                    TextField {
                        id: tfKeystorePassword
                        placeholderText: "Select keystore or certificate path..."
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Browse"
                        onClicked: {
                            // TODO: file dialog binding
                        }
                    }
                }

                // Alias
                RowLayout {
                    width: parent.width

                    Label {
                        text: qsTr("Alias")
                        Layout.minimumWidth: 110
                    }

                    TextField {
                        id: tfAlias
                        placeholderText: "Select keystore or certificate path..."
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Browse"
                        onClicked: {
                            // TODO: file dialog binding
                        }
                    }
                }

                // Alias password
                RowLayout {
                    width: parent.width

                    Label {
                        text: qsTr("Alias Password")
                        Layout.minimumWidth: 110
                    }

                    TextField {
                        id: tfAliasPassword
                        placeholderText: "Select keystore or certificate path..."
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Browse"
                        onClicked: {
                            // TODO: file dialog binding
                        }
                    }
                }

                // Profile
                RowLayout {
                    width: parent.width

                    Label {
                        text: qsTr("Profile")
                        Layout.minimumWidth: 110
                    }

                    TextField {
                        id: tfProfile
                        placeholderText: "Select keystore or certificate path..."
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Browse"
                        onClicked: {
                            // TODO: file dialog binding
                        }
                    }
                }

                // Certification
                RowLayout {
                    width: parent.width

                    Label {
                        text: qsTr("Certification")
                        Layout.minimumWidth: 110
                    }

                    TextField {
                        id: tfCertification
                        placeholderText: "Select keystore or certificate path..."
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Browse"
                        onClicked: {
                            // TODO: file dialog binding
                        }
                    }
                }
            }
        }

        GroupBox {
            id: gbHapTools
            title: "HAP Tools"
            visible: false
            Layout.fillWidth: true

            ColumnLayout {
                width: parent.width

                // HAP Packing tool
                RowLayout {
                    width: parent.width

                    Label {
                        text: qsTr("Packing")
                        Layout.minimumWidth: 110
                    }

                    TextField {
                        id: tfHapPacking
                        placeholderText: "Select keystore or certificate path..."
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Browse"
                        onClicked: {
                            sharedFileDialog.nameFilters = ["Keystore files (*.jks *.keystore *.*)"]
                            sharedFileDialog.callback = function(path) { tfHapPacking.text = path }
                            sharedFileDialog.open()
                        }
                    }
                }

                // HAP Unpack tool
                RowLayout {
                    width: parent.width

                    Label {
                        text: qsTr("Unpack")
                        Layout.minimumWidth: 110
                    }

                    TextField {
                        id: tfHapUnpack
                        placeholderText: "Select keystore or certificate path..."
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Browse"
                        onClicked: {
                            // TODO: file dialog binding
                        }
                    }
                }

                // Sign tool
                RowLayout {
                    width: parent.width

                    Label {
                        text: qsTr("Sign")
                        Layout.minimumWidth: 110
                    }

                    TextField {
                        id: tfHapSign
                        placeholderText: "Select keystore or certificate path..."
                        Layout.fillWidth: true
                    }

                    Button {
                        text: "Browse"
                        onClicked: {
                            // TODO: file dialog binding
                        }
                    }
                }
            }
        }
    }

    FileDialog {
        id: sharedFileDialog
        title: "Select File"
        property var callback: null
        
        onAccepted: {
            if (callback) {
                var filePath = selectedFile.toString()
                if (filePath.startsWith("file:///")) {
                    filePath = filePath.substring(8)
                }
                callback(filePath)
            }
        }
    }
}