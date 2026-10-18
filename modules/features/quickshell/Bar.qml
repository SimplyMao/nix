import QtQuick
import Quickshell

PanelWindow {
  id: bar

  required property ShellScreen modelData

  screen: modelData
  implicitHeight: 25
  color: Theme.surface

  anchors {
    bottom: true
    left: true
    right: true
  }

  Workspaces {
    screen: bar.modelData
    anchors.left: parent.left
    height: parent.height
  }

  Text {
    anchors.centerIn: parent
    text: Qt.formatDateTime(clock.date, "HH:mm")
    color: Theme.onSurface
    font.family: Theme.fontFamily
    font.pixelSize: 15

    SystemClock {
      id: clock
      precision: SystemClock.Minutes
    }
  }

  Tray {
    anchors.right: parent.right
    anchors.rightMargin: 8
    anchors.verticalCenter: parent.verticalCenter
  }
}
