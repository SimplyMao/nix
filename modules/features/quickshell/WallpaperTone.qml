import QtQuick
import Quickshell

// Samples the strip of wallpaper behind the bar and tells Theme whether it is light.
Canvas {
  id: root

  readonly property string source: "file://" + Quickshell.env("QS_THEME_DIR") + "/wallpaper"

  // Drawing the whole image 20x taller than the canvas leaves only its top 5% visible.
  width: 64
  height: 4
  opacity: 0

  function sample() {
    unloadImage(source);
    loadImage(source);
  }

  Component.onCompleted: sample()
  onImageLoaded: requestPaint()

  onPaint: {
    if (!isImageLoaded(source)) return;

    const ctx = getContext("2d");
    ctx.drawImage(source, 0, 0, width, height * 20);

    const data = ctx.getImageData(0, 0, width, height).data;
    let sum = 0;
    for (let i = 0; i < data.length; i += 4)
      sum += 0.2126 * data[i] + 0.7152 * data[i + 1] + 0.0722 * data[i + 2];

    Theme.wallpaperLight = sum / (data.length / 4) / 255 > 0.5;
  }

  // Theme colors are regenerated whenever the wallpaper changes.
  Connections {
    target: Theme
    function onSurfaceChanged() {
      root.sample();
    }
  }
}
