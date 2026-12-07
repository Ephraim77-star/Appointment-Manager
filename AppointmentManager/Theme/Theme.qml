pragma Singleton
import QtQuick

QtObject {
    id: theme

    property bool darkMode: false

    // --- Light palette ---
    readonly property color _lightBackground: "#f5f6f8"
    readonly property color _lightCardBackground: "#ffffff"
    readonly property color _lightSidebarBackground: "#ffffff"
    readonly property color _lightHeaderBackground: "#ffffff"
    readonly property color _lightTextPrimary: "#111827"
    readonly property color _lightTextSecondary: "#6b7280"
    readonly property color _lightBorderColor: "#e5e7eb"
    readonly property color _lightPrimaryColorLight: "#e8ecf9"

    // --- Dark palette ---
    readonly property color _darkBackground: "#14161c"
    readonly property color _darkCardBackground: "#1e2128"
    readonly property color _darkSidebarBackground: "#1a1d24"
    readonly property color _darkHeaderBackground: "#1a1d24"
    readonly property color _darkTextPrimary: "#f3f4f6"
    readonly property color _darkTextSecondary: "#9ca3af"
    readonly property color _darkBorderColor: "#2d313a"
    readonly property color _darkPrimaryColorLight: "#243055"

    // --- Resolved (mode-aware) colors — use these everywhere in the app ---
    readonly property color backgroundColor: darkMode ? _darkBackground : _lightBackground
    readonly property color cardBackground: darkMode ? _darkCardBackground : _lightCardBackground
    readonly property color sidebarBackground: darkMode ? _darkSidebarBackground : _lightSidebarBackground
    readonly property color headerBackground: darkMode ? _darkHeaderBackground : _lightHeaderBackground
    readonly property color textPrimary: darkMode ? _darkTextPrimary : _lightTextPrimary
    readonly property color textSecondary: darkMode ? _darkTextSecondary : _lightTextSecondary
    readonly property color borderColor: darkMode ? _darkBorderColor : _lightBorderColor
    readonly property color primaryColorLight: darkMode ? _darkPrimaryColorLight : _lightPrimaryColorLight

    // --- Brand color stays constant across both modes ---
    readonly property color primaryColor: "#1e3a8a"
    readonly property color primaryColorDark: "#152a63"
    readonly property color textOnPrimary: "#ffffff"

    // --- Status colors stay constant across both modes ---
    readonly property color statusUpcoming: "#1e3a8a"
    readonly property color statusMissed: "#c0392b"
    readonly property color statusCompleted: "#16a34a"
    readonly property color statusCancelled: "#9ca3af"

    // --- Sizing tokens ---
    readonly property int radiusCard: 14
    readonly property int radiusPill: 10
    readonly property int spacingSmall: 8
    readonly property int spacingMedium: 16
    readonly property int spacingLarge: 24

    readonly property int fontSizeSmall: 12
    readonly property int fontSizeBody: 14
    readonly property int fontSizeHeading: 20
    readonly property int fontSizeTitle: 26
}
