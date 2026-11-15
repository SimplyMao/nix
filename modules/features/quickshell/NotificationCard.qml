import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Services.Notifications

Rectangle {
  id: root

  required property Notification modelData

  readonly property bool critical: modelData.urgency === NotificationUrgency.Critical
  readonly property color accent: critical ? Theme.error : Theme.barText
  readonly property string icon: modelData.image
    || (modelData.appIcon ? Quickshell.iconPath(modelData.appIcon, true) : "")

  width: parent?.width ?? 0
  implicitHeight: content.implicitHeight + 24
  color: Theme.background
  border.width: 1
  border.color: accent

  // Critical notifications stay until dismissed; the rest time out unless hovered.
  Timer {
    running: !root.critical && !hover.containsMouse
    interval: root.modelData.expireTimeout > 0 ? root.modelData.expireTimeout : 5000
    onTriggered: root.modelData.expire()
  }

  MouseArea {
    id: hover
    anchors.fill: parent
    hoverEnabled: true
    acceptedButtons: Qt.LeftButton | Qt.RightButton
    cursorShape: Qt.PointingHandCursor
    onClicked: event => {
      // Left click runs the default action if there is one, right click just dismisses.
      const fallback = root.modelData.actions.find(a => a.identifier === "default");
      if (event.button === Qt.LeftButton && fallback)
        fallback.invoke();
      else
        root.modelData.dismiss();
    }
  }

  Column {
    id: content

    anchors.left: parent.left
    anchors.right: parent.right
    anchors.top: parent.top
    anchors.margins: 12
    spacing: 8

    Item {
      width: parent.width
      implicitHeight: appName.implicitHeight

      Label {
        id: appName
        width: parent.width - time.width - 12
        elide: Text.ElideRight
        text: `[ ${root.modelData.appName || "Notification"} ]`
        color: root.accent
      }

      Label {
        id: time
        anchors.right: parent.right
        text: Qt.formatDateTime(new Date(), "HH:mm")
        opacity: 0.6
      }
    }

    Row {
      width: parent.width
      spacing: 12

      IconImage {
        id: image
        visible: root.icon !== ""
        width: visible ? 32 : 0
        height: 32
        source: root.icon
      }

      Column {
        width: parent.width - (image.visible ? image.width + parent.spacing : 0)
        spacing: 4

        Label {
          width: parent.width
          visible: text !== ""
          text: root.modelData.summary
          wrapMode: Text.Wrap
          maximumLineCount: 2
          elide: Text.ElideRight
        }

        Label {
          width: parent.width
          visible: text !== ""
          text: root.modelData.body
          textFormat: Text.PlainText
          font.capitalization: Font.MixedCase
          wrapMode: Text.Wrap
          maximumLineCount: 4
          elide: Text.ElideRight
          opacity: 0.7
        }
      }
    }

    Flow {
      width: parent.width
      visible: actions.count > 0
      spacing: 8

      Repeater {
        id: actions
        model: root.modelData.actions.filter(a => a.identifier !== "default")

        BarButton {
          required property NotificationAction modelData
          label: modelData.text
          active: true
          onClicked: modelData.invoke()
        }
      }
    }
  }
}
