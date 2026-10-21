pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property bool open: false
  // Output name of the screen that was focused when the search opened.
  property string screen: ""

  function toggle() {
    if (open)
      open = false;
    else
      focusedOutput.running = true;
  }

  Process {
    id: focusedOutput
    command: ["niri", "msg", "--json", "focused-output"]
    stdout: StdioCollector {
      onStreamFinished: {
        root.screen = JSON.parse(text).name;
        root.open = true;
      }
    }
  }

  IpcHandler {
    target: "launcher"

    function toggle(): void {
      root.toggle();
    }
  }
}
