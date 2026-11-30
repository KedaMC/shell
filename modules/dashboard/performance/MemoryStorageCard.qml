pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Caelestia.Config
import Caelestia.I18n
import Caelestia.Services
import qs.components
import qs.components.controls
import qs.services
import qs.utils

StyledRect {
    id: root

    readonly property bool showStorage: Config.dashboard.performance.showStorage
    readonly property bool showMemory: Config.dashboard.performance.showMemory

    color: Colours.tPalette.m3surfaceContainer
    radius: Tokens.rounding.extraExtraLarge

    implicitWidth: layout.implicitWidth + Tokens.padding.extraLarge * 2
    implicitHeight: layout.implicitHeight + Tokens.padding.large * 2

    ColumnLayout {
        id: layout

        anchors.centerIn: parent
        spacing: Tokens.spacing.medium

        // Disk selector, above the gauges
        Loader {
            Layout.alignment: Qt.AlignHCenter
            z: 1 // Keep the menu above the gauges
            active: root.showStorage
            visible: active

            sourceComponent: SplitButton {
                type: SplitButton.Tonal
                disabled: !Storage.disks.length
                fallbackIcon: "storage"
                fallbackText: Tr.tr("No disks")
                minLeftWidth: gauges.implicitWidth * 0.5

                menuItems: disks.instances
                active: menuItems.find(m => m.modelData === Storage.primaryDisk) ?? menuItems[0] ?? null
                menu.onItemSelected: item => Storage.manualPrimaryDisk = (item as DiskItem).modelData

                Variants {
                    id: disks

                    model: Storage.disks

                    DiskItem {}
                }
            }
        }

        RowLayout {
            id: gauges

            Layout.alignment: Qt.AlignHCenter
            spacing: Tokens.spacing.extraLarge

            Loader {
                active: root.showStorage
                visible: active

                sourceComponent: Gauge {
                    icon: "hard_drive"
                    label: Tr.tr("Storage")
                    details: Storage.primaryDisk ? Units.formatKibUsage(Storage.primaryDisk.used, Storage.primaryDisk.total) : Tr.tr("No disks detected")
                    accent: Colours.palette.m3secondary
                    percentage: Storage.primaryDisk?.perc ?? 0

                    ServiceRef {
                        service: Storage
                    }
                }
            }

            Loader {
                active: root.showMemory
                visible: active

                sourceComponent: Gauge {
                    icon: "memory_alt"
                    label: Tr.tr("Memory")
                    details: Units.formatKibUsage(Memory.used, Memory.total)
                    accent: Colours.palette.m3tertiary
                    percentage: Memory.percentage

                    ServiceRef {
                        service: Memory
                    }
                }
            }
        }
    }

    component Gauge: ColumnLayout {
        id: gauge

        required property string icon
        required property string label
        required property string details
        required property color accent
        required property real percentage

        spacing: Tokens.spacing.extraSmall

        CircularProgress {
            Layout.alignment: Qt.AlignHCenter
            fgColour: gauge.accent
            value: gauge.percentage
            implicitSize: usageColumn.implicitHeight + thickness + Tokens.padding.large * 2
            startAngle: -225
            sweepAngle: 270

            Behavior on clampedVal {
                Anim {}
            }

            ColumnLayout {
                id: usageColumn

                anchors.centerIn: parent
                spacing: 0

                MaterialIcon {
                    Layout.alignment: Qt.AlignHCenter
                    text: gauge.icon
                    color: gauge.accent
                    fontStyle: Tokens.font.icon.medium
                }

                StyledText {
                    Layout.alignment: Qt.AlignHCenter
                    text: Strings.percentOne(gauge.percentage)
                    font: Tokens.font.title.builders.large.width(90).build()
                    color: gauge.accent
                }

                StyledText {
                    Layout.alignment: Qt.AlignHCenter
                    text: Tr.trCtx("Used", "storage used")
                    font: Tokens.font.body.small
                    color: Colours.palette.m3onSurfaceVariant
                }
            }
        }

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            text: gauge.label
            font: Tokens.font.title.medium
        }

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            Layout.minimumWidth: Tokens.sizes.dashboard.perfStorageTextWidth
            horizontalAlignment: Text.AlignHCenter
            text: gauge.details
            font: Tokens.font.body.medium
            color: gauge.accent
        }
    }

    component DiskItem: MenuItem {
        required property var modelData

        icon: modelData === Storage.primaryDisk ? "check" : ""
        text: modelData.mount
        activeIcon: "storage"
    }
}
