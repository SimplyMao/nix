import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Row {
  spacing: 2

  Repeater {
    model: SystemTray.items

    MouseArea {
      id: item

      required property SystemTrayItem modelData

      // Larger than the icon so it is easy to hit.
      width: 22
      height: 28
      acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
      cursorShape: Qt.PointingHandCursor

      onClicked: event => {
        if (event.button === Qt.MiddleButton)
          modelData.secondaryActivate();
        else if (event.button === Qt.RightButton || modelData.onlyMenu)
          menu.toggle();
        else
          modelData.activate();
      }
      onWheel: event => modelData.scroll(event.angleDelta.y, false)

      IconImage {
        anchors.centerIn: parent
        width: 16
        height: 16
        source: item.modelData.icon
      }

      QsMenuAnchor {
        id: menu

        function toggle() {
          if (visible)
            close();
          else if (item.modelData.hasMenu)
            open();
        }

        menu: item.modelData.menu
        anchor.item: item
        anchor.rect.y: item.height + 4
        anchor.edges: Edges.Top | Edges.Left
        anchor.gravity: Edges.Bottom | Edges.Right
      }
    }
  }
}
