import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import PasswordManager.FeatureMain

Item {
    id: root

    ColumnLayout {
        anchors.fill: parent

        // Text {
        //     id: header

        //     Layout.leftMargin: 15
        //     Layout.rightMargin: 15
        //     Layout.topMargin: 15

        //     text: qsTr("About project")
        //     font.pointSize: 16
        //     font.bold: true
        // }

        Pane {
            id: body

            Layout.fillHeight: true
            Layout.fillWidth: true

            Layout.leftMargin: 15
            Layout.rightMargin: 15
            Layout.bottomMargin: 15
            Layout.topMargin: 20

            //padding: 25

            background: Rectangle {
                color: "white"
            }

            clip: true

            ColumnLayout {
                // anchors.left: parent.left
                // anchors.right: parent.right

                //anchors.fill: parent
                width: parent.width
                //height: childrenRect.height
                //height: implicitHeight

                //padding: 20

                spacing: 20

                Pane {
                    Layout.fillWidth: true

                    padding: 20

                    background: Rectangle {
                        color: "#f5f8ff"
                        radius: 10
                    }

                    RowLayout {
                        anchors.fill: parent

                        spacing: 35

                        ColumnLayout {
                            Layout.fillWidth: true
                            Layout.fillHeight: true

                            spacing: 10

                            Rectangle {
                                Layout.preferredWidth: childrenRect.width + 15
                                Layout.preferredHeight: childrenRect.height + 10

                                color: "#e9f2ff"
                                radius: 7

                                Text {
                                    anchors.centerIn: parent

                                    text: qsTr("AES-256 STANDARD")
                                    color: "#0061ff"
                                }
                            }

                            Text {
                                Layout.fillWidth: true
                                Layout.fillHeight: true

                                text: qsTr("Reliable <font color='#146bfe'>Zero-Knowledge</font> Security")
                                color: "black"
                                textFormat: Text.StyledText
                                font.pointSize: 20
                                font.bold: true
                                wrapMode: Text.Wrap
                            }

                            Text {
                                Layout.fillWidth: true
                                Layout.fillHeight: true

                                text: qsTr("A password manager with a Zero-Knowledge architecture. Data is encrypted on the client side (AES-256), which prevents the provider from accessing the master password and storage content. The system ensures synchronization between devices without transferring decryption keys to the server.")
                                color: "#5d5e67"
                                font.pointSize: 10
                                wrapMode: Text.Wrap
                            }
                        }

                        Rectangle {
                            // Layout.fillWidth: true
                            // Layout.fillHeight: true
                            // Layout.preferredWidth: implicitWidth
                            // Layout.preferredHeight: implicitHeight
                            width: dataInfo.implicitWidth + 40
                            height: dataInfo.implicitHeight + 20

                            color: "white"
                            radius: 10

                            RowLayout {
                                id: dataInfo

                                anchors.centerIn: parent

                                spacing: 20

                                ColumnLayout {
                                    //Layout.alignment: Qt.AlignHCenter

                                    spacing: 0

                                    RowLayout {
                                        Layout.alignment: Qt.AlignHCenter

                                        spacing: 2

                                        Text {
                                            text: qsTr("256")
                                            font.pointSize: 22
                                            font.bold: true
                                        }

                                        Text {
                                            //Layout.alignment: Qt.AlignBottom

                                            text: qsTr("bit")
                                            font.pointSize: 10
                                            color: "#8e8e93"
                                        }
                                    }

                                    Text {
                                        text: qsTr("AES Encryption")
                                        font.pointSize: 8
                                        color: "#8e8e93"
                                    }
                                }

                                Rectangle {
                                    // height: parent.height * 0.75
                                    // width: 1

                                    Layout.preferredHeight: parent.height * 0.80
                                    Layout.preferredWidth: 1

                                    //color: "#eef0f2"
                                    color: "#e0e0e0"
                                }

                                ColumnLayout {
                                    //Layout.alignment: Qt.AlignHCenter

                                    spacing: 0

                                    RowLayout {
                                        Layout.alignment: Qt.AlignHCenter

                                        spacing: 2

                                        Text {
                                            //Layout.alignment: Qt.AlignHCenter

                                            text: qsTr("0")
                                            font.pointSize: 22
                                            font.bold: true
                                        }

                                        Text {
                                            //Layout.alignment: Qt.AlignBottom

                                            text: qsTr("kb")
                                            font.pointSize: 10
                                            color: "#8e8e93"
                                        }
                                    }

                                    Text {
                                        text: qsTr("Data on Server")
                                        font.pointSize: 8
                                        color: "#8e8e93"
                                    }
                                }
                            }
                        }
                    }
                }

                // Text {
                //     Layout.fillWidth: true

                //     text: qsTr("Reliable Zero-Knowledge Security")
                //     font.pointSize: 14
                //     font.bold: true
                // }

                // Text {
                //     Layout.fillWidth: true

                //     text: qsTr("Password manager designed with a focus on absolute user privacy. We strongly believe that your personal data should belong only to you, which is why our service is based on a zero-knowledge architecture.")
                //     color: "#4a4a4e"
                //     wrapMode: Text.Wrap
                //     font.pointSize: 10
                // }

                RowLayout {
                    // anchors.left: parent.left
                    // anchors.right: parent.right
                    Layout.fillWidth: true

                    spacing: 20

                    InfoBlock {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        //Layout.preferredHeight: implicitHeight

                        icon: "qrc:/assets/lock.svg"
                        headerText: "Local encryption"
                        bodyText: "All your passwords, payment details, and secure notes are encrypted directly on your device before they are sent. No sensitive data ever leaves your browser."
                    }

                    InfoBlock {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        //Layout.preferredHeight: implicitHeight

                        icon: "qrc:/assets/globe.svg"
                        headerText: "Blind Server (Zero-Knowledge)"
                        bodyText: "When syncing with the cloud, only an encrypted data array is sent to the server. The server does not physically have the decryption keys and does not know anything about your actual passwords."
                    }
                }

                RowLayout {
                    // anchors.left: parent.left
                    // anchors.right: parent.right
                    Layout.fillWidth: true

                    spacing: 15

                    InfoBlock {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        //Layout.preferredHeight: implicitHeight

                        icon: "qrc:/assets/key.svg"
                        headerText: "Master password and passphrase"
                        bodyText: "When you log in to a new device, the system will ask you to enter your unique passphrase. This passphrase is used for secure local database decryption and is never transmitted over the network."
                    }

                    InfoBlock {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        //Layout.preferredHeight: implicitHeight

                        icon: "qrc:/assets/lightning.svg"
                        headerText: "Symmetric encryption"
                        bodyText: "A strong symmetric encryption (AES-256) is used for instant and cryptographically resistant protection of the vault. One key is used for both sealing and opening your data."
                    }
                }
            }
        }
    }
}
