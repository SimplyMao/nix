import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
  id: root

  required property ShellScreen modelData

  screen: modelData
  // Follow focus like mako did; show everywhere if niri could not be asked.
  visible: Notifications.list.length > 0
    && (Notifications.screen === "" || Notifications.screen === modelData.name)
  color: "transparent"
  implicitWidth: 380
  implicitHeight: column.implicitHeight
  exclusiveZone: 0
  // Matches the existing niri layer-rule that hides notifications from screencasts.
  WlrLayershell.namespace: "notifications"
  WlrLayershell.layer: WlrLayer.Overlay

  anchors {
    top: true
    right: true
  }

  margins {
    top: 10
    // Lines up with the bar's right divider.
    right: 19
  }

  Column {
    id: column
    width: parent.width
    spacing: 10

    Repeater {
      model: Notifications.list

      NotificationCard {}
    }
  }
}
