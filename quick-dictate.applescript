-- Quick Dictation for iTerm2
-- This script opens a text field, waits for dictation (Fn Fn), then sends to iTerm2

tell application "iTerm"
	activate
end tell

-- Small dialog that accepts dictation
set userInput to text returned of (display dialog "🎤 Dictate now (Fn Fn), then click Send" default answer "" buttons {"Cancel", "Send"} default button "Send" with title "Dictate to iTerm")

-- Send the text to iTerm2
tell application "iTerm"
	tell current session of current window
		write text userInput
	end tell
end tell
