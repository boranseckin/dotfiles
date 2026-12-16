import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import "../../modules" as Modules

RowLayout {
  id: root
  spacing: 8

  property string submap: ""

  // Quickshell keeps `activeToplevel` (and its `activated`) pointing at the last focused window
  // when focus moves to an empty workspace, so the old title would linger. Hyprland's own
  // `activewindow` event reports the empty focus correctly, so track the title from it.
  // The event only arrives on the next focus change, so start from the stale-prone value.
  property string title: Hyprland.activeToplevel?.title ?? ""

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      if (event.name === "submap") {
        root.submap = event.data;
      } else if (event.name === "activewindow") {
        // Data is "class,title", or "," when nothing has focus. Titles may contain commas, so
        // split only at the first one.
        root.title = event.data.slice(event.data.indexOf(",") + 1);
      }
    }
  }

  Text {
    visible: root.submap.length > 0
    text: root.submap
    font.family: Modules.Colors.fontFamily
    font.pixelSize: Modules.Colors.fontSize
    font.italic: true
    color: Modules.Colors.border
  }

  Text {
    Layout.maximumWidth: 500
    elide: Text.ElideRight
    text: root.title
    font.family: Modules.Colors.fontFamily
    font.pixelSize: Modules.Colors.fontSize
    color: Modules.Colors.fg
  }
}
