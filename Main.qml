import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import PasswordManager.FeatureAuth
import PasswordManager.FeatureMain
import PasswordManager.FeaturePasswords
import PasswordManager.CoreUI

Window {
    width: 1100
    height: 640
    minimumWidth: 1000
    minimumHeight: 540
    maximumWidth: 1100
    maximumHeight: 640
    visible: true
    title: qsTr("Password Manager")

    NavigationManager {
        id: navigation
    }

    Component {
        id: passwordPage
        PasswordsPage {}
    }

    Component {
        id: aboutPage
        AboutPage {}
    }

    Component {
        id: loginPage
        LoginPage {}
    }

    Component {
        id: registerPage
        RegisterPage {}
    }

    property string currentPage: ""

    readonly property var pagesURI: {
        // AUTH
        "Login": loginPage,
        "Register": registerPage,

        // MAIN
        "Passwords": passwordPage,
        //"Settings": makeMainPageURI("Settings"),
        "About": aboutPage,
    }

    Connections {
        target: navigation

        function onNavigateTo(pageName) {
            if(currentPage !== pageName)
            {
                console.log(pageName)
                currentPage = pageName
                stackView.replace(pagesURI[pageName], StackView.Immediate)
            }
        }

        function onNavigateBack() {
            if (stackView.depth > 1)
            {
                stackView.pop()
            }
        }
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Sidebar {
            Layout.preferredWidth: Math.min(Window.window ? Window.window.width * 0.3 : 300, 270)
            Layout.fillHeight: true
        }

        Rectangle {
            id: view

            Layout.fillWidth: true
            Layout.fillHeight: true

            StackView {
                id: stackView

                anchors.fill: parent

                initialItem: AboutPage {}
            }
        }
    }
}
