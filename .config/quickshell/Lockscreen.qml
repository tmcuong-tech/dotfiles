pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Pam

Scope {
    id: root

    property bool locked: false

    // Authentication state lives at the root because the lock surface is
    // instantiated as a separate QML component per screen. Objects declared
    // inside that surface cannot be reached from here, so the surface only
    // calls back into these properties/functions.
    property string authPassword: ""
    property string statusText: ""
    property bool statusIsError: false
    property bool awaitingUserInput: false
    property bool hasPamError: false
    property int failedAttempts: 0
    property int focusRequest: 0
    property int clearInputRequest: 0

    readonly property string currentUser: Quickshell.env("USER") || Quickshell.env("LOGNAME") || "user"
    readonly property bool waitingForVisibleResponse:
        pam.active && root.awaitingUserInput && pam.responseVisible
    readonly property bool isAuthenticating:
        pam.active && !root.awaitingUserInput

    function submitPassword(password) {
        if (!locked) return

        // A PAM conversation can ask for additional input (visible or hidden).
        if (pam.active) {
            if (root.awaitingUserInput && pam.responseRequired) {
                if (password.length === 0 && !pam.responseVisible) {
                    showError("Please enter your password")
                    requestFocus()
                    return
                }
                root.awaitingUserInput = false
                root.hasPamError = false
                clearStatus()
                pam.respond(password)
            }
            return
        }

        if (password.length === 0) {
            showError("Please enter your password")
            requestFocus()
            return
        }

        authPassword = password
        awaitingUserInput = false
        hasPamError = false
        clearStatus()

        if (!pam.start()) {
            authPassword = ""
            showError("Unable to start authentication")
            requestFocus()
        }
    }

    function cancelAuth() {
        authPassword = ""
        awaitingUserInput = false
        hasPamError = false
        if (pam.active) pam.abort()
        clearInputRequest++
        showError("Authentication cancelled")
        requestFocus()
    }

    function showError(message) {
        statusText = message
        statusIsError = true
    }

    function clearStatus() {
        statusText = ""
        statusIsError = false
    }

    function requestFocus() {
        focusRequest++
    }

    function unlock() {
        authPassword = ""
        awaitingUserInput = false
        hasPamError = false
        failedAttempts = 0
        clearStatus()
        clearInputRequest++
        root.locked = false
    }

    WlSessionLock {
        id: sessionLock
        locked: root.locked

        onLockStateChanged: {
            if (!sessionLock.locked && root.locked) {
                root.unlock()
            }
        }

        WlSessionLockSurface {
            id: lockSurface
            color: Theme.bgSolid

            onVisibleChanged: {
                if (visible) focusTimer.restart()
            }

            Timer {
                id: focusTimer
                interval: 25
                repeat: false
                onTriggered: {
                    if (lockSurface.visible && passField.enabled) {
                        passField.forceActiveFocus()
                    }
                }
            }

            Rectangle {
                anchors.fill: parent
                color: Theme.bgSolid

                Keys.onEscapePressed: {
                    if (pam.active) {
                        root.cancelAuth()
                    } else {
                        passField.text = ""
                        if (root.statusText.length > 0) root.clearStatus()
                        passField.forceActiveFocus()
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: {
                        if (passField.enabled) passField.forceActiveFocus()
                    }
                }

                Column {
                    anchors.centerIn: parent
                    spacing: 16

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "\uF023"
                        color: root.isAuthenticating ? Theme.yellow : Theme.blue
                        font.family: Theme.fontFamily
                        font.pixelSize: 28
                    }

                    Text {
                        id: clock
                        anchors.horizontalCenter: parent.horizontalCenter
                        color: Theme.text
                        font.family: Theme.fontFamily
                        font.pixelSize: 56
                        font.bold: true
                        text: Qt.formatTime(new Date(), "HH:mm")
                    }

                    Text {
                        id: dateText
                        anchors.horizontalCenter: parent.horizontalCenter
                        color: Theme.teal
                        font.family: Theme.fontFamily
                        font.pixelSize: 16
                        text: Qt.formatDate(new Date(), "dddd, dd MMMM yyyy")
                    }

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        color: Theme.subtext
                        font.family: Theme.fontFamily
                        font.pixelSize: 13
                        text: "\uF007  " + root.currentUser
                    }

                    Item { width: 1; height: 4 }

                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 8

                        TextField {
                            id: passField
                            width: 260
                            height: 44
                            echoMode: root.waitingForVisibleResponse ? TextInput.Normal : TextInput.Password
                            passwordCharacter: "*"
                            passwordMaskDelay: 0
                            placeholderText: root.waitingForVisibleResponse
                                ? (pam.message.length > 0 ? pam.message : "Response")
                                : (root.awaitingUserInput && pam.message.length > 0 ? pam.message : "Password")
                            placeholderTextColor: Theme.overlay
                            color: Theme.text
                            font.family: Theme.fontFamily
                            font.pixelSize: 14
                            horizontalAlignment: Text.AlignHCenter
                            leftPadding: 14
                            rightPadding: 14
                            enabled: !pam.active || root.awaitingUserInput
                            focus: true
                            inputMethodHints: root.waitingForVisibleResponse
                                ? Qt.ImhNone
                                : (Qt.ImhHiddenText | Qt.ImhSensitiveData
                                    | Qt.ImhNoAutoUppercase | Qt.ImhNoPredictiveText)

                            background: Rectangle {
                                color: Theme.bg
                                radius: Theme.radius
                                border.color: root.isAuthenticating
                                    ? Theme.blue
                                    : (root.statusIsError
                                        ? Theme.red
                                        : (passField.activeFocus ? Theme.mauve : Theme.surfaceAlt))
                                border.width: 2
                            }

                            function submitCurrent() {
                                if (pam.active && !root.awaitingUserInput) return
                                const password = text
                                text = ""
                                root.submitPassword(password)
                            }

                            onAccepted: submitCurrent()

                            onTextEdited: {
                                if (root.statusText.length > 0 && !root.awaitingUserInput) {
                                    root.clearStatus()
                                }
                            }

                            Keys.onEscapePressed: {
                                if (pam.active) {
                                    root.cancelAuth()
                                } else {
                                    text = ""
                                    if (root.statusText.length > 0) root.clearStatus()
                                }
                            }

                            Component.onCompleted: focusTimer.restart()

                            Connections {
                                target: root
                                function onFocusRequestChanged() {
                                    if (passField.enabled) {
                                        passField.forceActiveFocus()
                                    }
                                    focusTimer.restart()
                                }
                                function onClearInputRequestChanged() {
                                    passField.text = ""
                                }
                            }
                        }

                        Rectangle {
                            width: 44
                            height: 44
                            radius: Theme.radius
                            color: actionMouse.containsMouse ? Theme.surface : Theme.bg
                            border.color: root.isAuthenticating ? Theme.red : Theme.surfaceAlt
                            border.width: 2

                            Text {
                                anchors.centerIn: parent
                                text: root.isAuthenticating ? "\uF00D" : "\uF061"
                                color: root.isAuthenticating ? Theme.red : Theme.blue
                                font.family: Theme.fontFamily
                                font.pixelSize: 15
                                font.bold: true
                            }

                            MouseArea {
                                id: actionMouse
                                anchors.fill: parent
                                hoverEnabled: true
                                onClicked: {
                                    if (root.isAuthenticating) {
                                        root.cancelAuth()
                                    } else {
                                        passField.submitCurrent()
                                    }
                                }
                            }
                        }
                    }

                    Text {
                        id: statusLabel
                        anchors.horizontalCenter: parent.horizontalCenter
                        visible: root.isAuthenticating || root.statusText.length > 0
                        text: root.isAuthenticating
                            ? "Authenticating\u2026"
                            : root.statusText
                        color: root.isAuthenticating
                            ? Theme.subtext
                            : (root.statusIsError ? Theme.red : Theme.subtext)
                        font.family: Theme.fontFamily
                        font.pixelSize: 12
                        horizontalAlignment: Text.AlignHCenter
                        wrapMode: Text.WordWrap
                        width: 340
                    }

                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 12
                        visible: !pam.active

                        Rectangle {
                            width: 120; height: 36; radius: Theme.radius
                            color: rebootMouse.containsMouse ? Theme.surface : Theme.bg
                            border.color: Theme.surfaceAlt; border.width: 1
                            Text { anchors.centerIn: parent; text: "Reboot"; color: Theme.peach; font.family: Theme.fontFamily; font.pixelSize: 12; font.bold: true }
                            MouseArea { id: rebootMouse; anchors.fill: parent; hoverEnabled: true; onClicked: Quickshell.execDetached(["sh", Quickshell.shellPath("bin/session-action"), "reboot"]) }
                        }

                        Rectangle {
                            width: 120; height: 36; radius: Theme.radius
                            color: powerMouse.containsMouse ? Theme.surface : Theme.bg
                            border.color: Theme.surfaceAlt; border.width: 1
                            Text { anchors.centerIn: parent; text: "Shutdown"; color: Theme.red; font.family: Theme.fontFamily; font.pixelSize: 12; font.bold: true }
                            MouseArea { id: powerMouse; anchors.fill: parent; hoverEnabled: true; onClicked: Quickshell.execDetached(["sh", Quickshell.shellPath("bin/session-action"), "poweroff"]) }
                        }
                    }
                }

                Timer {
                    interval: 1000
                    running: root.locked
                    repeat: true
                    triggeredOnStart: true
                    onTriggered: {
                        const now = new Date()
                        clock.text = Qt.formatTime(now, "HH:mm")
                        dateText.text = Qt.formatDate(now, "dddd, dd MMMM yyyy")
                    }
                }
            }
        }
    }

    PamContext {
        id: pam
        config: "login"

        onPamMessage: {
            if (pam.messageIsError && pam.message.length > 0) {
                root.hasPamError = true
                root.showError(pam.message)
            }

            if (pam.responseRequired) {
                if (!pam.responseVisible && root.authPassword.length > 0) {
                    const secret = root.authPassword
                    root.authPassword = ""
                    root.awaitingUserInput = false
                    pam.respond(secret)
                } else {
                    root.awaitingUserInput = true
                    if (!pam.messageIsError && pam.message.length > 0) {
                        root.statusText = pam.message
                        root.statusIsError = false
                    }
                    root.requestFocus()
                }
            } else {
                root.awaitingUserInput = false
                if (!pam.messageIsError && pam.message.length > 0) {
                    root.statusText = pam.message
                    root.statusIsError = false
                }
            }
        }

        onError: (error) => {
            root.authPassword = ""
            root.awaitingUserInput = false
            root.hasPamError = true
            root.showError(PamError.toString(error))
        }

        onCompleted: (result) => {
            root.authPassword = ""
            root.awaitingUserInput = false

            if (result === PamResult.Success) {
                root.unlock()
                return
            }

            root.clearInputRequest++

            if (result === PamResult.Failed) {
                root.failedAttempts++
                if (!root.hasPamError) {
                    root.showError(
                        root.failedAttempts > 1
                            ? "Incorrect password (" + root.failedAttempts + " failed attempts)"
                            : "Incorrect password"
                    )
                }
            } else if (result === PamResult.MaxTries) {
                if (!root.hasPamError) {
                    root.showError("Too many attempts. Try again later.")
                }
            } else {
                if (!root.hasPamError && root.statusText.length === 0) {
                    root.showError("Authentication error")
                }
            }

            root.hasPamError = false
            if (root.locked) root.requestFocus()
        }
    }

    Timer {
        id: authTimeoutTimer
        interval: 15000
        repeat: false
        running: root.locked && pam.active && !root.awaitingUserInput
        onTriggered: {
            root.authPassword = ""
            root.awaitingUserInput = false
            root.hasPamError = false
            if (pam.active) pam.abort()
            root.clearInputRequest++
            root.showError("Authentication timed out. Please try again.")
            root.requestFocus()
        }
    }

    onLockedChanged: {
        root.authPassword = ""
        root.awaitingUserInput = false
        root.hasPamError = false
        root.clearStatus()
        root.clearInputRequest++

        if (!root.locked) {
            root.failedAttempts = 0
            if (pam.active) pam.abort()
        } else {
            root.requestFocus()
        }
    }
}
