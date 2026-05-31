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

    Connections {
        target:  viewModel

        function onDisplayMessage(message) {
            banner.show(message)
        }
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

                    text: qsTr("Create your account")
                    font.bold: true
                    font.pointSize: 16
                }

                Text {
                    Layout.fillWidth: true
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Start securing your digital life today")
                    font.pointSize: 10
                    color: "#8e8e93"
                }
            }

            ColumnLayout {
                Layout.fillWidth: true

                Text {
                    horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Name")
                    font.pointSize: 10
                }

                InputField {
                    id: nameInput

                    Layout.fillWidth: true
                    Layout.preferredHeight: 40

                    fieldPlaceholderText: qsTr("ivan")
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

                buttonTextDefault: qsTr("Create Account")
                buttonTextLoading: qsTr("Loading...")

                //buttonText: qsTr("CONTINUE") // ПРОДОЛЖИТЬ
                mouseArea.onClicked: clickButtonAction.trigger()
            }

            RowLayout {
                Layout.alignment: Qt.AlignHCenter
                //Layout.fillWidth: true
                spacing: 4

                Text {
                    //Layout.fillWidth: true
                    //horizontalAlignment: Text.AlignRight
                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Have an account?")
                    font.pointSize: 10
                    color: "#4a4a4e"
                }

                Text {
                    id: loginAccount
                    //Layout.fillWidth: true
                    //horizontalAlignment: Text.AlignLeft
                    verticalAlignment: Text.AlignVCenter

                    text: qsTr("Sign in")
                    color: loginAccountArea.containsMouse ? "#0061ff" : "#0061ff"
                    font.pointSize: 10
                    font.underline: loginAccountArea.containsMouse

                    MouseArea {
                        id: loginAccountArea
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.PointingHandCursor

                        onClicked: {
                            navigation.goTo("Login")
                            //NavigationManager.goTo("Register")
                        }
                    }
                }
            }

            Action {
                id: clickButtonAction

                onTriggered: {
                    let name = nameInput.field.text
                    let username = usernameInput.field.text
                    let password = passwordInput.field.text

                    let nameValid = Validate.name(name)
                    let usernameValid = Validate.username(username)
                    let passwordValid = Validate.password(password)

                    if (usernameValid
                            && passwordValid
                            && nameValid)
                    {
                        viewModel.registerAccount(name,
                                                  username,
                                                  password)
                    }
                    else if (!passwordValid
                             && !usernameValid
                             && !nameValid)
                    {
                        usernameInput.wrongAnimation.start()
                        passwordInput.wrongAnimation.start()
                    }
                    else if (!nameValid)
                    {
                        usernameInput.wrongAnimation.start()
                    }
                    else if (!usernameValid)
                    {
                        usernameInput.wrongAnimation.start()
                    }
                    else if (!passwordValid)
                    {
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
