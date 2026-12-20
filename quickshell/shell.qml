import Quickshell
import Quickshell.Services.UPower
import Quickshell.Services.Pipewire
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

	PwObjectTracker { objects: [ Pipewire.defaultAudioSink ] }

	Rectangle {
		anchors.fill: parent
		radius: 10
		color: "#d114191e"
		border.color: "#232b33"

		Row {
			anchors.centerIn: parent
			spacing: 4

			Repeater {
				model: [
					{ name: "Launcher", icon: "\uf313", cmd: ["krunner"],  accent: true  },
					{ name: "Terminal", icon: "\uf120", cmd: ["ghostty"],  accent: false },
					{ name: "Browser",  icon: "\uf269", cmd: ["firefox"],  accent: false },
					{ name: "Files",    icon: "\uf07b", cmd: ["dolphin"],  accent: false }
				]

				delegate: Rectangle {
					required property var modelData
					width: 44; height: 44; radius: 10
					color: mouse.containsMouse ? "#1d252d" : "transparent"

					Text {
						anchors.centerIn: parent
						text: modelData.icon
						color: modelData.accent ? "#5ee3a8" : "#e6ebef"
						font.family: "JetBrainsMono Nerd Font"
						font.pixelSize: 18
					}

					MouseArea {
						id: mouse
						anchors.fill: parent
						hoverEnabled: true
						cursorShape: Qt.PointingHandCursor
						onClicked: Quickshell.execDetached(modelData.cmd)
					}
				}
			}
		}

		Row {
			anchors.right: parent.right
			anchors.rightMargin: 18
			anchors.verticalCenter: parent.verticalCenter
			spacing: 16

			Text {
				anchors.verticalCenter: parent.verticalCenter
				text: (UPower.displayDevice.state === UPowerDeviceState.Charging ? "\uf0e7 " : "\uf240 ")
				+ Math.round(UPower.displayDevice.percentage) + "%"
				color: "#c9d2da"
				font.family: "JetBrainsMono Nerd Font"
				font.pixelSize: 13
			}

			Text {
				property var sink: Pipewire.defaultAudioSink
				property bool muted: sink?.audio.muted ?? false
				property int vol: Math.round((sink?.audio.volume ?? 0) * 100)

				anchors.verticalCenter: parent.verticalCenter
				text: muted ? "\uf026 muted" : "\uf028 " + vol + "%"
				color: muted ? "#8b98a5" : "#c9d2da"
				font.family: "JetBrainsMono Nerd Font"
				font.pixelSize: 13

			}

			Column {
				anchors.verticalCenter: parent.verticalCenter
				spacing: 2

				Text {
					anchors.right: parent.right
					text: Qt.formatDateTime(clock.date, "h:mm AP")
					color: "#e6ebef"
					font.family: "JetBrains Mono"
					font.pixelSize: 13
				}

				Text {
					anchors.right: parent.right
					text: Qt.formatDateTime(clock.date, "ddd, MMM dd, yyyy")
					color: "#8b98a5"
					font.family: "JetBrains Mono"
					font.pixelSize: 11
				}
			}
		}
	}
}
