pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
  readonly property string fontFamily: "monospace"

  // Set by WallpaperTone; picks bar text that stays readable on the wallpaper.
  property bool wallpaperLight: false
  readonly property color barText: wallpaperLight ? "#000000" : "#ffffff"

  readonly property alias surface: colors.surface
  readonly property alias surfaceContainerHighest: colors.surface_container_highest
  readonly property alias onSurface: colors.on_surface
  readonly property alias onSurfaceVariant: colors.on_surface_variant
  readonly property alias outlineVariant: colors.outline_variant
  readonly property alias primary: colors.primary
  readonly property alias onPrimary: colors.on_primary
  readonly property alias error: colors.error
  readonly property alias onError: colors.on_error

  FileView {
    path: Quickshell.env("QS_THEME_DIR") + "/quickshell.json"
    watchChanges: true
    onFileChanged: reload()

    JsonAdapter {
      id: colors

      property string surface: "#1d1b20"
      property string surface_container_highest: "#36343b"
      property string on_surface: "#e6e0e9"
      property string on_surface_variant: "#cac4d0"
      property string outline_variant: "#49454f"
      property string primary: "#d0bcff"
      property string on_primary: "#381e72"
      property string error: "#f2b8b5"
      property string on_error: "#601410"
    }
  }
}
