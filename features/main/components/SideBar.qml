import QtQuick
import QtQuick.Layouts

Item {
    id: root

    Rectangle {
        id: menu

        anchors.fill: parent

        ColumnLayout {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top

            anchors.margins: 20

            spacing: 0

            SidebarTab {
                Layout.fillWidth: true
                Layout.preferredHeight: 40

                text: "Passwords"
                image: "qrc:/assets/password.svg"
                navigateTo: "Passwords"
            }

            SidebarTab {
                Layout.fillWidth: true
                Layout.preferredHeight: 40

                text: "Settings"
                image: "qrc:/assets/settings.svg"
                navigateTo: "Settings"
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 1

                Layout.topMargin: 10
                Layout.bottomMargin: 10

                color: "#e0e0e0"
            }

            SidebarTab {
                Layout.fillWidth: true
                Layout.preferredHeight: 40

                text: "About"
                image: "qrc:/assets/about.svg"
                navigateTo: "About"
            }

            NetworkWarning {
                Layout.fillWidth: true
                Layout.preferredHeight: implicitHeight
                Layout.topMargin: 20

                visible: true
            }

            // Category {
            //     Layout.fillWidth: true
            //     Layout.preferredHeight: 40
            //     categoryName: "work"
            //     roundColor: "#4F46E5"
            // }

            // Category {
            //     Layout.fillWidth: true
            //     Layout.preferredHeight: 40
            //     categoryName: "personal"
            //     roundColor: "#F97316"
            // }

            // Category {
            //     Layout.fillWidth: true
            //     Layout.preferredHeight: 40
            //     categoryName: "finance"
            //     roundColor: "#10B981"
            // }
        }

        ColumnLayout {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.margins: 20

            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 1

                Layout.topMargin: 10
                Layout.bottomMargin: 10

                color: "#e0e0e0"
            }

            Rectangle {
                id: profile

                Layout.fillWidth: true
                Layout.preferredHeight: 40

                RowLayout {
                    anchors.fill: parent

                    Rectangle {
                        Layout.fillHeight: true
                        Layout.preferredWidth: parent.height

                        color: "gray"
                        radius: 100
                    }

                    ColumnLayout {
                        Layout.fillHeight: true
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignLeft

                        spacing: 0

                        Text {
                            text: qsTr("Full name")
                            font.pointSize: 10
                        }

                        Text {
                            text: qsTr("@username")
                            font.pointSize: 10
                        }
                    }
                }

                MouseArea {
                    id: profileArea

                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor

                    onClicked: {
                        navigation.goTo("Login")
                    }
                }
            }
        }
    }
}
