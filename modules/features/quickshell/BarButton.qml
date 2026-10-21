import QtQuick

MouseArea {
  id: root

  required property string label
  property bool active: false
  property color color: Theme.barText

  // Brackets are swapped for spaces when inactive so the width never shifts.
  implicitWidth: text.implicitWidth
  implicitHeight: text.implicitHeight
  cursorShape: Qt.PointingHandCursor

  Label {
    id: text
    text: root.active ? `[ ${root.label} ]` : `  ${root.label}  `
    color: root.color
    opacity: root.enabled ? 1 : 0.4
  }
}
