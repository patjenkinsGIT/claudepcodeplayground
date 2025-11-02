#!/bin/bash
# Dictation Helper for iTerm2
# Usage: Run this script, speak your command, and it will be typed into iTerm2

# Create a temporary file for the dictated text
TEMP_FILE=$(mktemp)

# Use AppleScript to create a dictation dialog
osascript <<EOF
-- Create a simple dialog to capture dictation
set dictatedText to text returned of (display dialog "Press Fn Fn to dictate, then click OK" default answer "" buttons {"Cancel", "OK"} default button "OK")

-- Write to temp file
do shell script "echo " & quoted form of dictatedText & " > '$TEMP_FILE'"

-- Type the text into iTerm2
tell application "iTerm"
    tell current session of current window
        write text dictatedText
    end tell
end tell
EOF

# Clean up
rm -f "$TEMP_FILE"
