#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_NAME="TopToDo"
APP_EXECUTABLE="$ROOT_DIR/dist/$APP_NAME.app/Contents/MacOS/$APP_NAME"
WORK_DIR="$(mktemp -d "$ROOT_DIR/.ui-smoke.XXXXXX")"
DATA_FILE="$WORK_DIR/todos.json"
LOG_FILE="$WORK_DIR/app.log"
APP_PID=""

cleanup() {
    if [[ -n "$APP_PID" ]] && kill -0 "$APP_PID" 2>/dev/null; then
        kill "$APP_PID" 2>/dev/null || true
        wait "$APP_PID" 2>/dev/null || true
    fi
}
trap cleanup EXIT

if [[ ! -x "$APP_EXECUTABLE" ]]; then
    echo "UI smoke check requires dist/TopToDo.app. Run make app first." >&2
    exit 1
fi

echo "Launching an isolated TopToDo instance..."
TOPTODO_PERSISTENCE_URL="$DATA_FILE" "$APP_EXECUTABLE" -ApplePersistenceIgnoreState YES >"$LOG_FILE" 2>&1 &
APP_PID=$!

osascript - "$APP_PID" <<'APPLESCRIPT'
using terms from application "System Events"
on elementWithIdentifier(rootElement, wantedIdentifier)
    try
        if (value of attribute "AXIdentifier" of rootElement as text) is wantedIdentifier then
            return rootElement
        end if
    end try

    try
        repeat with childElement in (UI elements of rootElement)
            set foundElement to my elementWithIdentifier(childElement, wantedIdentifier)
            if foundElement is not missing value then
                return foundElement
            end if
        end repeat
    end try

    return missing value
end elementWithIdentifier

on waitForElement(rootElement, wantedIdentifier, timeoutSeconds)
    set deadline to (current date) + timeoutSeconds
    repeat
        set foundElement to my elementWithIdentifier(rootElement, wantedIdentifier)
        if foundElement is not missing value then
            return foundElement
        end if
        if (current date) > deadline then
            error "Timed out waiting for accessibility identifier: " & wantedIdentifier
        end if
        delay 0.2
    end repeat
end waitForElement

on pressElement(targetElement)
    perform action "AXPress" of targetElement
end pressElement

on run argv
    set appPID to (item 1 of argv) as integer
    set smokeTitle to "UI smoke task"
    set smokeNote to "UI smoke note"

    tell application "System Events"
        set deadline to (current date) + 15
        repeat until (exists (first process whose unix id is appPID))
            if (current date) > deadline then error "TopToDo did not appear as an accessible process."
            delay 0.2
        end repeat

        tell (first process whose unix id is appPID)
            set frontmost to true
            repeat until (exists window 1)
                if (current date) > deadline then error "TopToDo did not open a window."
                delay 0.2
            end repeat
            set mainWindow to window 1
            set taskInput to my waitForElement(mainWindow, "today.newTaskInput", 15)
            set value of attribute "AXFocused" of taskInput to true
            delay 0.2
            if not frontmost or not (value of attribute "AXFocused" of taskInput) then error "Cannot focus task input."
            keystroke "123"
            set clearDraft to my waitForElement(mainWindow, "today.clearDraft", 5)
            my pressElement(clearDraft)
            delay 0.2
            if not (value of attribute "AXFocused" of taskInput) then error "Clearing lost input focus."
            if (value of attribute "AXValue" of taskInput as text) is not "" then error "Draft was not cleared."
            set value of attribute "AXValue" of taskInput to smokeTitle
            set addButton to my waitForElement(mainWindow, "today.addTask", 15)
            set deadline to (current date) + 5
            repeat until (enabled of addButton)
                if (current date) > deadline then error "Task input did not enable Add."
                delay 0.2
            end repeat
            my pressElement(addButton)

            set noteToggle to my waitForElement(mainWindow, "today.task.0.noteToggle", 10)
            if (value of attribute "AXFocused" of taskInput) is true then error "Add button left the input focused."
            set taskTitle to my waitForElement(mainWindow, "today.task.0.title", 10)
            if (role of taskTitle) is "AXTextField" then error "New task unexpectedly entered title editing."
            my pressElement(noteToggle)
            set noteEditor to my waitForElement(mainWindow, "today.task.0.noteEditor", 10)
            set value of attribute "AXFocused" of noteEditor to true
            delay 0.2
            if not frontmost or not (value of attribute "AXFocused" of noteEditor) then error "Cannot focus note."
            keystroke smokeNote
            set deadline to (current date) + 5
            repeat until (value of attribute "AXValue" of noteEditor as text) is smokeNote
                if (current date) > deadline then error "The note editor did not receive the note."
                delay 0.2
            end repeat
            key code 53
            delay 0.2
            set noteEditor to my waitForElement(mainWindow, "today.task.0.noteEditor", 5)
            if (value of attribute "AXFocused" of noteEditor) is true then error "Escape left the note focused."
            my pressElement(noteToggle)

            set completeButton to my waitForElement(mainWindow, "today.task.0.complete", 10)
            my pressElement(completeButton)

            set moveButton to my waitForElement(mainWindow, "today.task.0.moveToPool", 10)
            my pressElement(moveButton)
        end tell
    end tell
end run
end using terms from
APPLESCRIPT

sleep 1

if [[ ! -f "$DATA_FILE" ]]; then
    echo "UI smoke check failed: the isolated persistence file was not written." >&2
    exit 1
fi

if ! awk '
    /"taskPoolItems" : \[/ { inPool = 1 }
    inPool && /"title" : "UI smoke task"/ { foundTitle = 1 }
    inPool && /"isCompleted" : true/ { foundCompleted = 1 }
    inPool && /"text" : "UI smoke note"/ { foundNote = 1 }
    END { exit !(inPool && foundTitle && foundCompleted && foundNote) }
' "$DATA_FILE"; then
    echo "UI smoke check failed: expected completed task and its note were not persisted in Task Pool." >&2
    exit 1
fi

screencapture -x "$WORK_DIR/final.png" 2>/dev/null || true
echo "UI smoke check passed. Artifacts: $WORK_DIR"
