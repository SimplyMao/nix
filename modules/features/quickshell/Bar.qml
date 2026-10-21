import QtQuick
import Quickshell
import Quickshell.Wayland

PanelWindow {
  id: bar

  required property ShellScreen modelData
  readonly property bool searching: Launcher.open && Launcher.screen === modelData.name

  screen: modelData
  implicitHeight: 34
  color: "transparent"
  WlrLayershell.keyboardFocus: searching ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

  WallpaperTone {}

  anchors {
    top: true
    left: true
    right: true
  }

  Row {
    id: left
    anchors.left: parent.left
    // Lines up with niri's 20px struts, where the window focus ring sits.
    anchors.leftMargin: 19
    anchors.verticalCenter: parent.verticalCenter
    spacing: 16

    Divider {
      anchors.verticalCenter: parent.verticalCenter
    }
    Media {
      id: media
      anchors.verticalCenter: parent.verticalCenter
      visible: !bar.searching
    }
    Loader {
      anchors.verticalCenter: parent.verticalCenter
      active: bar.searching
      visible: active
      width: media.implicitWidth
      height: media.implicitHeight
      sourceComponent: Component {
        Search {}
      }
    }
    Divider {
      anchors.verticalCenter: parent.verticalCenter
    }
  }

  Label {
    readonly property var player: media.player
    readonly property string track: player?.trackTitle
      ? [player.trackArtist, player.trackTitle].filter(s => s).join(" - ")
      : ""

    anchors.centerIn: parent
    // Stay clear of whichever side is wider so the text never overlaps.
    width: Math.min(implicitWidth, parent.width - 2 * (Math.max(left.width, right.width) + 40))
    elide: Text.ElideRight
    horizontalAlignment: Text.AlignHCenter
    text: bar.searching ? (Launcher.mode === "wallpapers" ? "Wallpaper select" : "Commands active") : track || "maoOS"
    font.capitalization: bar.searching || track ? Font.AllUppercase : Font.MixedCase
  }

  Row {
    id: right
    anchors.right: parent.right
    anchors.rightMargin: 19
    anchors.verticalCenter: parent.verticalCenter
    spacing: 24

    Divider {
      anchors.verticalCenter: parent.verticalCenter
    }
    Tray {
      anchors.verticalCenter: parent.verticalCenter
    }
    Workspaces {
      screen: bar.modelData
      anchors.verticalCenter: parent.verticalCenter
    }
    Label {
      anchors.verticalCenter: parent.verticalCenter
      text: `[ Time: ${Qt.formatDateTime(clock.date, "HH:mm")} ]`

      SystemClock {
        id: clock
        precision: SystemClock.Minutes
      }
    }
    Divider {
      anchors.verticalCenter: parent.verticalCenter
    }
  }
}
