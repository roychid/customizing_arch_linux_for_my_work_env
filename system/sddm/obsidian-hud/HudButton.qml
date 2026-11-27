import QtQuick
import QtQuick.Shapes

Item {
    id: b
    property string label: ""
    property bool danger: false
    signal activated()
    width: 128
    height: 36
    readonly property color tone: danger ? "#e0503a" : "#7ce000"

    Shape {
        anchors.fill: parent
        layer.enabled: true
        layer.samples: 4
        ShapePath {
            strokeColor: b.tone
            strokeWidth: 2
            fillColor: area.containsMouse ? b.tone : Qt.rgba(0.03, 0.09, 0.05, 0.6)
            joinStyle: ShapePath.MiterJoin
            startX: 10; startY: 1
            PathLine { x: b.width - 1; y: 1 }
            PathLine { x: b.width - 1; y: b.height - 10 }
            PathLine { x: b.width - 10; y: b.height - 1 }
            PathLine { x: 1; y: b.height - 1 }
            PathLine { x: 1; y: 10 }
            PathLine { x: 10; y: 1 }
        }
    }
    Text {
        anchors.centerIn: parent
        width: parent.width - 16
        horizontalAlignment: Text.AlignHCenter
        elide: Text.ElideRight
        text: b.label
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 12
        font.bold: true
        font.letterSpacing: 2
        color: area.containsMouse ? "#050807" : b.tone
    }
    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: b.activated()
    }
}
