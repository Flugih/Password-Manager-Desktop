import QtQuick
import QtQuick.Layouts

Item {
    id: root
    //anchors.fill: parent

    property alias categoryName: name.text
    property alias roundColor: round.color

    Rectangle {
        //anchors.fill: parent
        width: contentRow.implicitWidth + 10
        // height: childrenRect.height + 10

        //width: 100
        height: 25

        color: "white"
        radius: 8
        border.color: "#eef0f2"
        border.width: 2

        Row {
            id: contentRow

            //anchors.fill: parent
            anchors.verticalCenter: parent.verticalCenter

            leftPadding: 10

            spacing: 5

            Rectangle {
                id: round

                width: 10
                height: 10

                anchors.verticalCenter: parent.verticalCenter

                //color: "#316fee"
                radius: 100
            }

            Text {
                id: name
                //anchors.verticalCenter: parent.verticalCenter
                //text: qsTr("personal")
            }
        }
    }
}
