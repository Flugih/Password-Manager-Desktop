import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import PasswordManager.CoreUI

Item {
    Pane {
        //anchors.fill: parent
        width: parent.width
        height: implicitHeight + 10

        leftPadding: 15
        rightPadding: 15

        background: Rectangle {
            color: "#fff9db"
            border.color: "#ffe066"
            radius: 10
        }

        clip: true

        Text {
            width: parent.width - 25
            anchors.centerIn: parent

            wrapMode: Text.WordWrap
            textFormat: Text.StyledText
            font.pointSize: 10

            color: "#856404"

            text: "<b>" + qsTr("Passwords not synced:") + "</b> " +
                  qsTr("You are currently in offline mode. Changes made here won't be saved to the cloud until you") +
                  "<b>" + " <font color='#856404'>" + " <a href='signin'>" + qsTr("sign in") + "</a>. " + "</font> " + "</b>" +
                  qsTr("Please be careful.")

            onLinkActivated: (link) => {
                if (link === "signin")
                {
                    console.log("login window");
                    navigation.goTo("Login")
                }
            }
        }
    }
}
