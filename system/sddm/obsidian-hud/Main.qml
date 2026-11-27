import QtQuick
import QtQuick.Shapes

Rectangle {
    id: root
    width: 1366
    height: 768
    color: "#050807"

    readonly property color accent: "#7ce000"
    readonly property string fontName: "JetBrainsMono Nerd Font"
    property int userIndex: userModel.lastIndex >= 0 ? userModel.lastIndex : 0
    property int sessionIndex: sessionModel.lastIndex >= 0 ? sessionModel.lastIndex : 0
    property bool failed: false

    function rows(m) { return (m.count !== undefined) ? m.count : m.rowCount() }
    function userName(i) {
        var n = userModel.data(userModel.index(i, 0), Qt.UserRole + 1)
        return n ? n : userModel.lastUser
    }
    function sessionName(i) {
        var n = sessionModel.data(sessionModel.index(i, 0), Qt.UserRole + 4)
        return n ? n : "Session"
    }
    function doLogin() { sddm.login(userName(userIndex), pw.text, sessionIndex) }

    Image {
        anchors.fill: parent
        source: "background.png"
        fillMode: Image.PreserveAspectCrop
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            pw.text = ""
            root.failed = true
            pw.forceActiveFocus()
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            var d = new Date()
            clock.text = Qt.formatTime(d, "hh:mm AP")
            dateText.text = Qt.formatDate(d, "dddd, MMMM d, yyyy")
        }
    }

    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        y: root.height * 0.05
        spacing: 2
        Text {
            id: clock
            anchors.horizontalCenter: parent.horizontalCenter
            font.family: root.fontName
            font.pixelSize: root.height * 0.05
            font.weight: Font.Light
            color: "#cfe9cf"
        }
        Text {
            id: dateText
            anchors.horizontalCenter: parent.horizontalCenter
            font.family: root.fontName
            font.pixelSize: root.height * 0.02
            color: "#5f8f45"
        }
    }

    Item {
        id: panel
        width: 560
        height: 270
        anchors.centerIn: parent
        anchors.verticalCenterOffset: -root.height * 0.04
        scale: root.height / 720
        transformOrigin: Item.Center

        Shape {
            anchors.fill: parent
            layer.enabled: true
            layer.samples: 4
            ShapePath {
                strokeColor: root.accent
                strokeWidth: 2.5
                fillColor: Qt.rgba(0.03, 0.10, 0.06, 0.82)
                joinStyle: ShapePath.MiterJoin
                startX: 1; startY: 56
                PathLine { x: 160; y: 56 }
                PathLine { x: 216; y: 1 }
                PathLine { x: 559; y: 1 }
                PathLine { x: 559; y: 269 }
                PathLine { x: 56; y: 269 }
                PathLine { x: 1; y: 214 }
                PathLine { x: 1; y: 56 }
            }
            ShapePath {
                strokeWidth: -1
                fillColor: root.accent
                startX: 1; startY: 1
                PathLine { x: 200; y: 1 }
                PathLine { x: 160; y: 41 }
                PathLine { x: 1; y: 41 }
                PathLine { x: 1; y: 1 }
            }
            ShapePath {
                strokeColor: root.accent
                strokeWidth: 2
                fillColor: "transparent"
                startX: 18; startY: 86
                PathLine { x: 18; y: 70 }
                PathLine { x: 34; y: 70 }
                PathMove { x: 158; y: 70 }
                PathLine { x: 174; y: 70 }
                PathLine { x: 174; y: 86 }
                PathMove { x: 174; y: 210 }
                PathLine { x: 174; y: 226 }
                PathLine { x: 158; y: 226 }
                PathMove { x: 34; y: 226 }
                PathLine { x: 18; y: 226 }
                PathLine { x: 18; y: 210 }
            }
        }

        Text {
            x: 16
            y: 3
            text: "LOG IN"
            font.family: root.fontName
            font.pixelSize: 26
            font.bold: true
            font.letterSpacing: 1
            color: "#050807"
        }

        Item {
            x: 26
            y: 78
            width: 140
            height: 140
            clip: true
            Image {
                anchors.fill: parent
                source: "face.png"
                fillMode: Image.PreserveAspectCrop
                smooth: true
            }
            Rectangle {
                anchors.fill: parent
                color: root.accent
                opacity: 0.10
            }
            Rectangle {
                width: parent.width
                height: 3
                color: root.accent
                opacity: 0.55
                SequentialAnimation on y {
                    loops: Animation.Infinite
                    NumberAnimation { from: 0; to: 137; duration: 2200; easing.type: Easing.InOutSine }
                    NumberAnimation { from: 137; to: 0; duration: 2200; easing.type: Easing.InOutSine }
                }
            }
        }

        HudField {
            id: userField
            x: 215
            y: 70
            label: "USERNAME"
            Text {
                anchors.verticalCenter: parent.verticalCenter
                width: parent.width
                elide: Text.ElideRight
                text: root.userName(root.userIndex).toUpperCase()
                font.family: root.fontName
                font.pixelSize: 20
                font.bold: true
                font.letterSpacing: 2
                color: root.accent
            }
        }
        MouseArea {
            x: 215
            y: 70
            width: 300
            height: 52
            enabled: root.rows(userModel) > 1
            cursorShape: enabled ? Qt.PointingHandCursor : Qt.ArrowCursor
            onClicked: root.userIndex = (root.userIndex + 1) % root.rows(userModel)
        }

        HudField {
            id: pwField
            x: 215
            y: 150
            label: "PASSWORD"
            line: root.failed ? "#e0503a" : root.accent
            TextInput {
                id: pw
                anchors.fill: parent
                verticalAlignment: TextInput.AlignVCenter
                echoMode: TextInput.Password
                passwordCharacter: "•"
                font.family: root.fontName
                font.pixelSize: 18
                font.letterSpacing: 3
                color: root.accent
                clip: true
                focus: true
                cursorDelegate: Rectangle { width: 2; color: root.accent }
                onAccepted: root.doLogin()
                onTextChanged: root.failed = false
            }
        }

        Text {
            x: 215
            y: 214
            text: root.failed ? "ACCESS DENIED" : "PRESS ENTER TO AUTHENTICATE"
            font.family: root.fontName
            font.pixelSize: 11
            font.bold: true
            font.letterSpacing: 2
            color: root.failed ? "#e0503a" : "#3f7a1a"
        }

        Row {
            anchors.horizontalCenter: parent.horizontalCenter
            y: 292
            spacing: 10
            HudButton {
                width: 140
                label: root.sessionName(root.sessionIndex).toUpperCase()
                onActivated: root.sessionIndex = (root.sessionIndex + 1) % root.rows(sessionModel)
            }
            HudButton {
                visible: sddm.canSuspend
                label: "SUSPEND"
                onActivated: sddm.suspend()
            }
            HudButton {
                visible: sddm.canReboot
                label: "RESTART"
                onActivated: sddm.reboot()
            }
            HudButton {
                visible: sddm.canPowerOff
                label: "SHUTDOWN"
                danger: true
                onActivated: sddm.powerOff()
            }
        }
    }

    Text {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.margins: 16
        text: sddm.hostName
        font.family: root.fontName
        font.pixelSize: 11
        color: "#2f4a25"
    }

    Component.onCompleted: pw.forceActiveFocus()
}
