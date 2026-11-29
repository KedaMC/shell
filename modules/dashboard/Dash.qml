import QtQuick.Layouts
import Caelestia.Config
import qs.components
import qs.components.filedialog
import qs.services
import qs.modules.dashboard.dash

RowLayout {
    id: root

    required property ScreenState screenState
    required property FileDialog facePicker

    spacing: Tokens.spacing.medium

    ColumnLayout {
        spacing: Tokens.spacing.medium

        Rect {
            Layout.fillWidth: true
            Layout.preferredWidth: Tokens.sizes.dashboard.userWidth
            Layout.preferredHeight: Tokens.sizes.dashboard.userHeight

            radius: Tokens.rounding.extraLarge

            User {
                id: user

                screenState: root.screenState
                facePicker: root.facePicker
            }
        }

        Rect {
            Layout.fillWidth: true
            Layout.preferredHeight: resources.implicitHeight

            radius: Tokens.rounding.large

            Resources {
                id: resources
            }
        }

        Rect {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Layout.preferredHeight: dateTime.implicitHeight

            radius: Tokens.rounding.large

            DateTime {
                id: dateTime
            }
        }
    }

    Rect {
        Layout.preferredWidth: media.implicitWidth
        Layout.fillHeight: true

        radius: Tokens.rounding.extraLarge * 2

        Media {
            id: media
        }
    }

    component Rect: StyledRect {
        color: Colours.tPalette.m3surfaceContainer
    }
}
