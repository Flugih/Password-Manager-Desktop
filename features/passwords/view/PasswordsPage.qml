import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window
import QtQuick.Effects

import PasswordManager.Shared
import PasswordManager.FeaturePasswords

Item {
    id: root

    ColumnLayout {
        anchors.fill: parent

        spacing: 0

        RowLayout {
            Layout.fillWidth: true
            Layout.preferredWidth: implicitWidth

            Layout.leftMargin: 15
            Layout.rightMargin: 15
            //Layout.bottomMargin: 15
            Layout.topMargin: 20

            // Text {
            //     id: header

            //     text: qsTr("Passwords")
            //     font.pointSize: 16
            //     font.bold: true
            // }

            // Item {
            //     Layout.fillWidth: true
            // }

            InputField {
                id: searchInput

                Layout.fillWidth: true
                Layout.preferredHeight: 35

                fieldPlaceholderText: qsTr("Search...")
            }

            Item {
                Layout.fillWidth: true
            }

            Rectangle {
                // height: 30
                // width: childrenRect.width + 30

                Layout.preferredWidth: newItemText.implicitWidth + 30
                Layout.preferredHeight: 35

                //anchors.right: parent.right

                color: "#2971f3"
                radius: 8

                Text {
                    id: newItemText

                    anchors.centerIn: parent

                    text: qsTr("New item")
                    color: "white"
                    font.bold: true
                }

                MouseArea {
                    id: newItemArea

                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                }
            }
        }

        SyncWarning {
            Layout.fillWidth: true
            Layout.leftMargin: 15
            Layout.rightMargin: 15
            Layout.topMargin: 15

            visible: true
        }

        Rectangle {
            id: passwordsList

            Layout.fillHeight: true
            Layout.fillWidth: true

            Layout.leftMargin: 15
            Layout.rightMargin: 15
            Layout.bottomMargin: 15
            Layout.topMargin: 20

            color: "transparent"
            // radius: 12
            // border.color: "#e0e0e0"
            // border.width: 1

            clip: true

            Text {
                anchors.centerIn: parent
                text: qsTr("empty buddy")
            }
        }

        // MultiEffect {
        //     width: passwordsList.width
        //     height: passwordsList.height
        //     anchors.top: passwordsList.bottom
        //     anchors.topMargin: 20
        //     anchors.horizontalCenter: parent.horizontalCenter

        //     source: passwordsList

        //     blurEnabled: true
        //     blur: 0.6
        // }
    }
}
