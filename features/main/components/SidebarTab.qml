import QtQuick
import QtQuick.Layouts

Item {
    id: root

    property alias text: tabText.text
    property alias image: tabImage.source
    property string navigateTo: ""

    Rectangle {
        id: container

        // Layout.fillWidth: true
        // Layout.preferredHeight: 40

        anchors.fill: parent

        color: tabArea.containsMouse ? "#ececef" : "white"
        radius: 10

        Behavior on color {
            ColorAnimation {
                duration: 100
            }
        }

        Row {
            anchors.verticalCenter: parent.verticalCenter
            leftPadding: 10

            spacing: 10

            Image {
                id: tabImage

                sourceSize: Qt.size(20, 20)
                anchors.verticalCenter: parent.verticalCenter
            }

            Text {
                id: tabText

                font.pointSize: 12
            }
        }

        MouseArea {
            id: tabArea

            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor

            onClicked: {
                navigation.goTo(navigateTo)
            }
        }
    }
}
