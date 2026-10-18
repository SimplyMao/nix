import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Row {
  spacing: 5

  Repeater {
    model: SystemTray.items

    MouseArea {
      id: item

      required property SystemTrayItem modelData

      width: 15
      height: 15
      acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton

      onClicked: event => {
        if (event.button === Qt.LeftButton && !modelData.onlyMenu) {
          modelData.activate();
        } else if (event.button === Qt.MiddleButton) {
          modelData.secondaryActivate();
        } else if (modelData.hasMenu) {
          const pos = mapToItem(null, 0, height);
          modelData.display(QsWindow.window, pos.x, pos.y);
        }
      }
      onWheel: event => modelData.scroll(event.angleDelta.y, false)

      IconImage {
        anchors.fill: parent
        source: item.modelData.icon
      }
    }
  }
}
