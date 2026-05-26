import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

import PasswordManager.CoreUI

Item {
    id: root

    implicitHeight: banner.implicitHeight

    Connections {
        target: UIStateManager

        function onNetworkStatusChanged(status) {
            if (status)
            {
                banner.bannerState = "hidden";
            }
            else
            {
                banner.bannerState = "visible";
            }
        }
    }

    Pane {
        id: banner

        property string bannerState: definitionState() // hidden/visible
        state: bannerState

        width: parent.width
        height: implicitHeight + 10

        leftPadding: 15
        rightPadding: 15

        clip: true

        background: Rectangle {
            color: "#fff5f5"
            border.color: "#ffc9c9"
            radius: 10
        }

        function definitionState() {
            let status = UIStateManager.getNetworkStatus();

            //console.log("Status: " + status);

            if(!status)
            {
                return "visible";
            }
            else
            {
                return "hidden";
            }
        }

        states: [
            State {
                name: "hidden"
                PropertyChanges {
                    target: banner
                    visible: false
                    x: -banner.width * 1.5
                }
            },

            State {
                name: "visible"
                PropertyChanges {
                    target: banner
                    visible: true
                    x: 0
                }
            }
        ]

        Behavior on x {
            NumberAnimation {
                duration: 250
                easing.type: Easing.InOutQuad
            }
        }

        Behavior on visible {
            NumberAnimation {
                duration: 500
                easing.type: Easing.OutCirc
            }
        }

        ColumnLayout {
            anchors.fill: parent

            spacing: 0

            Text {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignHCenter

                wrapMode: Text.WordWrap
                textFormat: Text.StyledText
                font.pointSize: 10
                font.bold: true

                color: "#c92a2a"

                text: qsTr("No Connection")
            }

            Text {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignHCenter

                wrapMode: Text.WordWrap
                textFormat: Text.StyledText
                font.pointSize: 10

                color: "#c92a2a"

                text: qsTr("System is currently offline. Some features might be unavailable.")
            }

        }
    }
}
