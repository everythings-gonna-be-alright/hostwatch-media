-- Sends Time Travel (and steps back) to the demo build only: every key is sent after checking the demo is in front.
on run argv
    tell application "System Events"
        set frontmost of (first process whose bundle identifier is "tech.hostwatch.demo") to true
        delay 0.6
        if bundle identifier of (first process whose frontmost is true) is not "tech.hostwatch.demo" then return "the demo is not in front: nothing sent"
        keystroke "t" using {option down, command down}
        repeat (item 1 of argv as integer) times
            delay 1.2
            if bundle identifier of (first process whose frontmost is true) is not "tech.hostwatch.demo" then return "lost the front: stopped"
            keystroke "[" using {command down}
        end repeat
        return "sent"
    end tell
end run
