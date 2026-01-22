-- Claude Auto-Approve AppleScript
-- Watches for "Claude for Chrome" permission window and auto-approves with Cmd+Return
-- Window name includes profile suffix like "Claude for Chrome - Chad (Personal)"

on run
    repeat
        try
            tell application "System Events"
                tell process "Google Chrome"
                    -- Find any window whose name starts with "Claude for Chrome"
                    set claudeWindows to (every window whose name starts with "Claude for Chrome")
                    if (count of claudeWindows) > 0 then
                        set claudeWindow to item 1 of claudeWindows

                        -- Focus Chrome and raise the window
                        set frontmost to true
                        perform action "AXRaise" of claudeWindow

                        -- Small delay to ensure window is focused
                        delay 0.1

                        -- Send Cmd+Return to approve (Allow for Session)
                        keystroke return using command down

                        -- Log approval
                        log "Auto-approved Claude permission"
                    end if
                end tell
            end tell
        on error errMsg
            -- Ignore errors, just keep watching
        end try

        -- Check every 0.5 seconds
        delay 0.5
    end repeat
end run
