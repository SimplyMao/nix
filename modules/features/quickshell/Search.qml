import QtQuick
import Quickshell

Rectangle {
  id: root

  property int selected: 0

  // Each result is { name, run }, so apps and wallpapers share the same list.
  readonly property var results: {
    const query = input.text.trim().toLowerCase();

    if (Launcher.mode === "wallpapers")
      return Launcher.wallpapers
        .map(path => ({ name: path.split("/").pop(), run: () => Quickshell.execDetached(["theme", path]) }))
        .filter(item => item.name.toLowerCase().includes(query));

    if (!query) return [];

    // Lower is better: name prefix, then anywhere in the name, then the other fields.
    const rank = entry => {
      const name = entry.name.toLowerCase();
      if (name.startsWith(query)) return 0;
      if (name.includes(query)) return 1;
      const extra = [entry.genericName, entry.comment, String(entry.keywords)].join(" ").toLowerCase();
      return extra.includes(query) ? 2 : -1;
    };

    return DesktopEntries.applications.values
      .filter(entry => !entry.noDisplay)
      .map(entry => ({ entry, rank: rank(entry) }))
      .filter(match => match.rank >= 0)
      .sort((a, b) => a.rank - b.rank || a.entry.name.localeCompare(b.entry.name))
      .slice(0, 20)
      .map(match => ({ name: match.entry.name, run: () => match.entry.execute() }));
  }

  function launch(item) {
    if (!item) return;
    item.run();
    Launcher.open = false;
  }

  color: "transparent"
  border.width: 1
  border.color: Theme.barText

  Label {
    id: open
    anchors.left: parent.left
    anchors.leftMargin: 12
    anchors.verticalCenter: parent.verticalCenter
    text: "["
  }

  TextInput {
    id: input

    anchors.left: open.right
    anchors.leftMargin: 8
    anchors.verticalCenter: parent.verticalCenter
    width: 110
    clip: true
    color: Theme.barText
    font.family: Theme.fontFamily
    font.pixelSize: 13
    font.letterSpacing: 1
    focus: true

    Component.onCompleted: forceActiveFocus()
    onTextChanged: root.selected = 0
    onAccepted: root.launch(root.results[root.selected])
    Keys.onEscapePressed: Launcher.open = false
    Keys.onUpPressed: root.selected = Math.max(root.selected - 1, 0)
    Keys.onDownPressed: root.selected = Math.min(root.selected + 1, root.results.length - 1)
    Keys.onTabPressed: root.selected = (root.selected + 1) % Math.max(root.results.length, 1)
    Keys.onBacktabPressed: root.selected = (root.selected - 1 + root.results.length) % Math.max(root.results.length, 1)

    Label {
      visible: !input.text
      text: Launcher.mode === "wallpapers" ? "wallpaper" : "command"
      opacity: 0.4
      font.capitalization: Font.MixedCase
    }
  }

  Label {
    id: close
    anchors.left: input.right
    anchors.leftMargin: 8
    anchors.verticalCenter: parent.verticalCenter
    text: "]"
  }

  ListView {
    id: results

    anchors.left: close.right
    anchors.right: parent.right
    anchors.leftMargin: 12
    anchors.rightMargin: 12
    anchors.top: parent.top
    anchors.bottom: parent.bottom
    orientation: ListView.Horizontal
    spacing: 8
    clip: true
    interactive: false
    model: root.results
    currentIndex: root.selected
    // Keep the selected result in view as it moves past the edge.
    onCurrentIndexChanged: positionViewAtIndex(currentIndex, ListView.Contain)

    delegate: BarButton {
      required property var modelData
      required property int index

      anchors.verticalCenter: parent?.verticalCenter
      label: modelData.name
      active: index === root.selected
      onClicked: root.launch(modelData)
    }
  }
}
