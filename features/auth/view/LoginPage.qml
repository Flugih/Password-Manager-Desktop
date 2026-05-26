import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import PasswordManager.Shared
import PasswordManager.FeatureAuth
import PasswordManager.CoreUI

import "js/Validate.js" as Validate

Item {
    id: root

    AuthViewModel {
        id: viewModel
    }

    Pane {
        anchors.centerIn: parent
        width: parent.width * 0.5 + 25

        padding: 25

        background: Rectangle {
            color: "white"
            radius: 15
        }

        ColumnLayout {
            anchors.fill: parent

            spacing: 25

            ColumnLayout {
                Layout.fillWidth: true

                Text {
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Welcome back!")
                    font.bold: true
                    font.pointSize: 16
                }

                Text {
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Access your secure PasswordManager vault")
                    font.pointSize: 10
                    color: "#8e8e93"
                }
            }

            ColumnLayout {
                Layout.fillWidth: true

                Text {
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Username")
                    font.pointSize: 10
                }

                InputField {
                    id: usernameInput

                    Layout.fillWidth: true
                    Layout.preferredHeight: 40

                    fieldPlaceholderText: qsTr("@tagnameusername")
                }
            }

            ColumnLayout {
                Layout.fillWidth: true

                Text {
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Password")
                    font.pointSize: 10
                }

                InputField {
                    id: passwordInput

                    Layout.fillWidth: true
                    Layout.preferredHeight: 40

                    fieldPlaceholderText: qsTr("*******")
                }
            }

            ConfirmButton {
                id: confirmButton

                Layout.fillWidth: true
                Layout.preferredHeight: 45

                buttonTextDefault: qsTr("Sign In")
                buttonTextLoading: qsTr("Loading...")

                mouseArea.onClicked: clickButtonAction.trigger()
            }

            RowLayout {
                Layout.alignment: Qt.AlignHCenter

                spacing: 4

                Text {
                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Don't have an account?")
                    font.pointSize: 10
                    color: "#4a4a4e"
                }

                Text {
                    id: createAccount

                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Create one")
                    color: createAccountArea.containsMouse ? "#0061ff" : "#0061ff"
                    font.pointSize: 10
                    font.underline: createAccountArea.containsMouse

                    MouseArea {
                        id: createAccountArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor

                        onClicked: {
                            navigation.goTo("Register")
                        }
                    }
                }
            }

            Action {
                id: clickButtonAction

                onTriggered: {
                    let username = usernameInput.field.text
                    let password = passwordInput.field.text

                    let usernameValid = Validate.username(username)
                    let passwordValid = Validate.password(password)

                    if (usernameValid && passwordValid)
                    {
                        console.log("all right")
                        viewModel.login(username, password)
                    }
                    else if (!passwordValid && !usernameValid)
                    {
                        console.log("all bad")
                        usernameInput.wrongAnimation.start()
                        passwordInput.wrongAnimation.start()
                    }
                    else if (!usernameValid)
                    {
                        console.log("username bad")
                        usernameInput.wrongAnimation.start()
                    }
                    else if (!passwordValid)
                    {
                        console.log("password bad")
                        passwordInput.wrongAnimation.start();
                    }
                }
            }
        }
    }

    InfoDisplay {
        id: banner

        width: implicitWidth

        backgroungColor: "#fff9db"
        borderColor: "#ffe066"
        textColor: "#856404"
        buttonBackgroundColor: "#ebdca5"
        buttonTextColor: "#856404"
    }
}
