import QtQuick
import Quickshell.Services.Mpris

Rectangle {
  id: root

  property int source: 0
  readonly property list<MprisPlayer> players: Mpris.players.values
  readonly property MprisPlayer player: players.length ? players[source % players.length] : null

  implicitWidth: row.implicitWidth + 32
  implicitHeight: 24
  color: "transparent"
  border.width: 1
  border.color: Theme.barText

  Row {
    id: row
    anchors.centerIn: parent
    spacing: 24

    BarButton {
      label: "Rewind"
      enabled: root.player?.canGoPrevious ?? false
      onClicked: root.player.previous()
    }

    BarButton {
      label: "Pause"
      active: root.player?.playbackState === MprisPlaybackState.Paused
      enabled: root.player?.canPause ?? false
      onClicked: root.player.pause()
    }

    BarButton {
      label: "Play"
      active: root.player?.isPlaying ?? false
      enabled: root.player?.canPlay ?? false
      onClicked: root.player.play()
    }

    BarButton {
      label: "Source"
      enabled: root.players.length > 1
      onClicked: root.source = (root.source + 1) % root.players.length
    }
  }
}
