pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import "../../modules" as Modules

RowLayout {
  id: root
  spacing: 4

  // Hyprland's `focused` doesn't change when a special workspace is shown on top of the
  // normal one, so track the scratchpad ourselves. Starts false, which is wrong if quickshell
  // starts while the scratchpad is open, until the next toggle.
  // TODO: Compare the event's monitor with the bar's screen for multi-monitor setups.
  property bool specialOpen: false

  Connections {
    target: Hyprland
    function onRawEvent(event) {
      // Data is "special:magic,DP-1" on open and ",DP-1" on close.
      if (event.name === "activespecial") {
        root.specialOpen = event.data.split(",")[0].length > 0;
      }
    }
  }

  Repeater {
    model: Hyprland.workspaces

    delegate: Rectangle {
      id: ws
      required property var modelData

      // The focused workspace is drawn filled, or as an outline while the scratchpad covers it.
      readonly property bool filled: ws.modelData.focused && !root.specialOpen
      readonly property bool outlined: ws.modelData.focused && root.specialOpen

      // Special workspaces (scratchpads) have negative ids and names like "special:magic",
      // which overflow the fixed-size pill. Hide them, as Waybar does by default.
      visible: ws.modelData.id >= 0
      implicitWidth: 22
      implicitHeight: 22
      radius: Modules.Colors.radius / 2
      color: {
        if (ws.filled)
          return Modules.Colors.highlight;
        if (ws.modelData.urgent)
          return Modules.Colors.alert;
        return "transparent";
      }
      border.color: Modules.Colors.highlight
      border.width: ws.outlined && !ws.modelData.urgent ? 2 : 0

      Text {
        anchors.centerIn: parent
        text: ws.modelData.name
        // Dark text only on the blue fill: an outlined pill shows the dark bar behind it.
        color: {
          if (ws.filled)
            return Modules.Colors.bg;
          if (ws.modelData.urgent)
            return Modules.Colors.fg;
          if (ws.outlined)
            return Modules.Colors.highlight;
          return Modules.Colors.border;
        }
        font.family: Modules.Colors.fontFamily
        font.pixelSize: Modules.Colors.fontSize - 2
        font.bold: ws.modelData.focused
      }

      MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: ws.modelData.activate()
      }
    }
  }
}
