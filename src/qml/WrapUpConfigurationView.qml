import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

ScrollView {
    id: root
    anchors.fill: parent

    ColumnLayout {
        width: Math.max(implicitWidth, root.availableWidth)

        Label {
            text: "Wrap-up Configuration"
            font.pixelSize: 20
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
                }

                RadioButton {
                    id: harmonyRadio
                    text: "HarmonyOS"
                }
            }
        }
    }

    // ColumnLayout {
    //     anchors.fill: parent
    //     // anchors.margins: 20
    //     // spacing: 16

    //     Label {
    //         text: "Wrap-up Configuration"
    //         font.pixelSize: 20
    //         Layout.alignment: Qt.AlignHCenter
    //     }

    //     GroupBox {
    //         title: "Signing Type"
    //         Layout.fillWidth: true

    //         RowLayout {
    //             spacing: 20

    //             RadioButton {
    //                 id: androidRadio
    //                 text: "Android"
    //                 checked: true
    //             }

    //             RadioButton {
    //                 id: harmonyRadio
    //                 text: "HarmonyOS"
    //             }
    //         }
    //     }

    //     GroupBox {
    //         title: "Keystore / Certificate"
    //         Layout.fillWidth: true

    //         RowLayout {
    //             spacing: 8

    //             TextField {
    //                 id: keyPath
    //                 placeholderText: "Select keystore or certificate path..."
    //                 Layout.fillWidth: true
    //             }

    //             Button {
    //                 text: "Browse"
    //                 onClicked: {
    //                     // TODO: file dialog binding
    //                 }
    //             }
    //         }
    //     }

    //     GroupBox {
    //         title: "Output Directory"
    //         Layout.fillWidth: true

    //         RowLayout {
    //             spacing: 8

    //             TextField {
    //                 id: outputPath
    //                 placeholderText: "Select output directory..."
    //                 Layout.fillWidth: true
    //             }

    //             Button {
    //                 text: "Browse"
    //                 onClicked: {
    //                     // TODO: file dialog binding
    //                 }
    //             }
    //         }
    //     }

    //     GroupBox {
    //         title: "Options"
    //         Layout.fillWidth: true

    //         ColumnLayout {
    //             spacing: 8
    //             CheckBox { text: "Verify signature after signing"; checked: true }
    //             CheckBox { text: "Overwrite existing files"; checked: false }
    //         }
    //     }

    //     RowLayout {
    //         Layout.alignment: Qt.AlignRight
    //         spacing: 12

    //         Button {
    //             text: "Save Configuration"
    //             onClicked: {
    //                 // TODO: save config logic
    //             }
    //         }
            
    //         Button {
    //             text: "Start Signing"
    //             highlighted: true
    //             onClicked: {
    //                 // TODO: trigger signing process
    //             }
    //         }
    //     }
    // }
}