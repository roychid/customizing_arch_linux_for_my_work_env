import QtQuick
import QtQuick.Shapes

Item {
    id: f
    property string label: ""
    property color line: "#7ce000"
    default property alias content: slot.data
    width: 300
    height: 52

    Shape {
        anchors.fill: parent
        layer.enabled: true
        layer.samples: 4
        ShapePath {
            strokeColor: f.line
            strokeWidth: 2.5
            fillColor: Qt.rgba(0.03, 0.09, 0.05, 0.6)
            joinStyle: ShapePath.MiterJoin
            startX: 1; startY: 1
            PathLine { x: f.width - 1; y: 1 }
            PathLine { x: f.width - 1; y: f.height - 1 }
            PathLine { x: 1; y: f.height - 1 }
            PathLine { x: 1; y: 1 }
        }
        ShapePath {
            strokeWidth: -1
            fillColor: f.line
            startX: f.width - 135; startY: f.height - 1
            PathLine { x: f.width - 122; y: f.height - 15 }
            PathLine { x: f.width - 1; y: f.height - 15 }
            PathLine { x: f.width - 1; y: f.height - 1 }
            PathLine { x: f.width - 135; y: f.height - 1 }
        }
    }
    Text {
        anchors.right: parent.right
        anchors.rightMargin: 8
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 2
        text: f.label
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 9
        font.bold: true
        color: "#050807"
    }
    Item {
        id: slot
        x: 14
        y: 6
        width: parent.width - 28
        height: parent.height - 24
    }
}
