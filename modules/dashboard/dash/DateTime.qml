pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Caelestia.Config
import Caelestia.I18n
import qs.components
import qs.services

Item {
    id: root

    anchors.fill: parent
    implicitHeight: layout.implicitHeight + Tokens.padding.large * 2

    ColumnLayout {
        id: layout

        anchors.centerIn: parent
        spacing: Tokens.spacing.extraSmall

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: Tokens.spacing.small

            ClockText {
                text: Time.hourStr
            }

            ClockText {
                text: ":"
                color: Colours.palette.m3primary
            }

            ClockText {
                text: Time.minuteStr
            }

            Loader {
                asynchronous: true
                active: Config.dashboard.showClockSeconds
                visible: active

                sourceComponent: ClockText {
                    text: ":"
                    color: Colours.palette.m3primary
                }
            }

            Loader {
                asynchronous: true
                active: Config.dashboard.showClockSeconds
                visible: active

                sourceComponent: ClockText {
                    text: Time.format("ss")
                }
            }

            Loader {
                asynchronous: true
                active: Units.twelveHourClock
                visible: active

                sourceComponent: StyledText {
                    text: Time.amPmStr
                    color: Colours.palette.m3primary
                    font: Tokens.font.clock.size(18).weight(Font.DemiBold).build()
                }
            }
        }

        StyledText {
            Layout.alignment: Qt.AlignHCenter
            text: Time.format("d MMMM yyyy")
            color: Colours.palette.m3primary
            font: Tokens.font.title.small
        }
    }

    component ClockText: StyledText {
        color: Colours.palette.m3secondary
        font: Tokens.font.clock.size(28).weight(Font.DemiBold).build()
    }
}
