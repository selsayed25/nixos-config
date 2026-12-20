import Quickshell
import Quickshell.Services.UPower
import Quickshell.Services.Pipewire
import Quickshell.Io
import QtQuick

PanelWindow {
	anchors { bottom: true; left: true; right: true }
	margins { left: 16; right: 16; bottom: 12 }
	implicitHeight: 56
	color: "transparent"
	id: bar
	property int currentDesktop: 1

	Process {
		id: deskQuery
		command: ["busctl", "--user", "call", "org.kde.KWin", "/KWin", "org.kde.KWin", "currentDesktop"]
		stdout: StdioCollector {
			onStreamFinished: {
				const n = parseInt(this.text.split(" ")[1]);
				if (!isNaN(n)) bar.currentDesktop = n;
			}
		}
	}

	Timer {
		interval: 500; running: true; repeat: true
		onTriggered: deskQuery.running = true
	}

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
			anchors.left: parent.left
			anchors.leftMargin: 8
			anchors.verticalCenter: parent.verticalCenter
			spacing: 4

			Repeater {
				model: ["code", "debate", "school", "sec"]

				delegate: Rectangle {
					required property string modelData
					required property int index
					property bool active: bar.currentDesktop === index + 1

					height: 44
					width: label.implicitWidth + 24
					radius: 10
					color: active ? "#1d252d" : (ws.containsMouse ? "#161c22" : "transparent")

					Text {
						id: label
						anchors.centerIn: parent
						text: (index + 1) + " " + modelData
						color: active ? "#5ee3a8" : "#8b98a5"
						font.family: "JetBrains Mono"
						font.pixelSize: 12
						font.bold: active
					}

					MouseArea {
						id: ws
						anchors.fill: parent
						hoverEnabled: true
						cursorShape: Qt.PointingHandCursor
						onClicked: Quickshell.execDetached(["busctl", "--user", "call",
														   "org.kde.kglobalaccel", "/component/kwin",
										 "org.kde.kglobalaccel.Component", "invokeShortcut",
										 "s", "Switch to Desktop " + (index + 1)])
					}
				}
			}
		}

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
				property int pct: Math.round(UPower.displayDevice.percentage * 100)
				property bool charging: UPower.displayDevice.state === UPowerDeviceState.Charging

				anchors.verticalCenter: parent.verticalCenter
				text: (charging ? "\uf0e7 " : "\uf240 ") + pct + "%"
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
