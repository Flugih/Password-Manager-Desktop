import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

Item {
    id: root

    property alias headerText: header.text
    property alias bodyText: body.text
    property alias icon: iconImage.source

    implicitHeight: container.implicitHeight

    Pane {
        id: container

        anchors.fill: parent
        //width: parent.width
        //height: implicitHeight + 16

        padding: 20

        background: Rectangle {
            //color: "#f8fafc"
            color: "white"
            // color: containerMouseArea.containsMouse ? "#f8fafc" : "white"
            radius: 10
            border.color: "#eef0f2"
        }

        RowLayout {
            anchors.fill: parent

            spacing: 20

            Rectangle {
                Layout.alignment: Qt.AlignTop
                // Layout.fillWidth: true
                // Layout.fillHeight: true

                Layout.preferredWidth: 40
                Layout.preferredHeight: 40

                color: "#f0f4ff"
                radius: 5

                Image {
                    id: iconImage

                    sourceSize: Qt.size(20, 20)
                    anchors.centerIn: parent
                }

                MultiEffect {
                    source: iconImage

                    anchors.fill: iconImage
                    colorization: 1.0
                    brightness: 1.0
                    colorizationColor: "#0061ff"
                }
            }

            ColumnLayout {
                //anchors.fill: parent
                //Layout.fillWidth: true
                //Layout.fillHeight: true

                spacing: 8

                Text {
                    id: header

                    Layout.fillWidth: true

                    font.pointSize: 11
                    font.bold: true
                    wrapMode: Text.Wrap
                }

                Text {
                    id: body

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    color: "#6b7280"
                    wrapMode: Text.Wrap
                }
            }
        }
    }
}
