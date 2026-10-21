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

    BarButton {
      required property Windowset modelData
      required property int index

      label: `${index + 1}`
      active: modelData.active || modelData.urgent
      color: modelData.urgent ? (Theme.wallpaperLight ? Theme.onError : Theme.error) : Theme.barText
      onClicked: modelData.activate()
    }
  }
}
