pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  id: root

  property bool open: false
  // Output name of the screen that was focused when the search opened.
  property string screen: ""
  // What the search lists: "apps" or "wallpapers".
  property string mode: "apps"
  property list<string> wallpapers: []

  function toggle(mode) {
    if (open && root.mode === mode) {
      open = false;
      return;
    }
    root.mode = mode;
    // Rescanned on every open so newly added wallpapers show up.
    if (mode === "wallpapers")
      wallpaperList.running = true;
    focusedOutput.running = true;
  }

  Process {
    id: wallpaperList
    command: ["sh", "-c", 'find -L "${WALLPAPER_DIR:-$HOME/nix/walls}" -maxdepth 1 -type f | sort']
    stdout: StdioCollector {
      onStreamFinished: root.wallpapers = text.split("\n").filter(path => path)
    }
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
      root.toggle("apps");
    }

    function wallpapers(): void {
      root.toggle("wallpapers");
    }
  }
}
