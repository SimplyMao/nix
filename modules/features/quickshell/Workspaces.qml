import QtQuick
import Quickshell
import Quickshell.WindowManager

Row {
  id: root

  required property ShellScreen screen

  readonly property list<Windowset> windowsets: WindowManager.screenProjection(screen).windowsets
    .filter(w => w.shouldDisplay)
    .sort((a, b) => a.coordinates[a.coordinates.length - 1] - b.coordinates[b.coordinates.length - 1])

  Repeater {
    model: root.windowsets

    MouseArea {
      required property Windowset modelData
      required property int index

      width: root.height
      height: root.height
      onClicked: modelData.activate()

      Rectangle {
        anchors.fill: parent
        color: parent.modelData.urgent ? Theme.error : parent.modelData.active ? Theme.primary : "transparent"
      }

      Text {
        anchors.centerIn: parent
        text: parent.index + 1
        color: parent.modelData.urgent ? Theme.onError : parent.modelData.active ? Theme.onPrimary : Theme.onSurfaceVariant
        font.family: Theme.fontFamily
        font.pixelSize: 15
      }
    }
  }
}
