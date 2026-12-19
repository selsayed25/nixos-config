import Quickshell
import QtQuick

PanelWindow {
	anchors { bottom: true; left: true; right: true }
	margins { left: 16; right: 16; bottom: 12 }
	implicitHeight: 56
	color: "transparent"

	SystemClock {
		id: clock
		precision: SystemClock.Minutes
	}

	Rectangle {
		anchors.fill: parent
		radius: 10
		color: "#d114191e"
		border.color: "#232b33"

		Column {
			anchors.right: parent.right
			anchors.rightMargin: 18
			anchors.verticalCenter: parent.verticalCenter
			spacing: 2

			Text {
				anchors.right: parent.right
				//anchors.rightMargin: 18
				//anchors.verticalCenter: parent.verticalCenter
				text: Qt.formatDateTime(clock.date, "ddd, MMM dd, yyyy")
				color: "#8b98a5"
				font.family: "JetBrains Mono"
				font.pixelSize: 13
			}
		
			Text {
				anchors.right: parent.right
				//anchors.rightMargin: 18
				//anchors.verticalCenter: parent.verticalCenter
				text: Qt.formatDateTime(clock.date, "h:mm AP")
				color: "#e6ebef"
				font.family: "JetBrains Mono"
				font.pixelSize: 13
			}
		}
	}
}
