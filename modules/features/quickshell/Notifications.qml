pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Notifications

Singleton {
  id: root

  readonly property list<Notification> list: server.trackedNotifications.values
  // Output name of the screen that was focused when the latest notification arrived.
  property string screen: ""

  function dismissAll() {
    for (const n of root.list.slice())
      n.dismiss();
  }

  NotificationServer {
    id: server

    keepOnReload: false
    actionsSupported: true
    bodySupported: true
    imageSupported: true

    onNotification: notification => {
      notification.tracked = true;
      focusedOutput.running = true;
    }
  }

  Process {
    id: focusedOutput
    command: ["niri", "msg", "--json", "focused-output"]
    stdout: StdioCollector {
      onStreamFinished: root.screen = JSON.parse(text).name
    }
  }

  IpcHandler {
    target: "notifications"

    function dismissAll(): void {
      root.dismissAll();
    }
  }
}
