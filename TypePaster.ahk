#Requires AutoHotkey v2.0

ShiftMap := Map(
    "~", "``",
    "!", "1",
    "@", "2",
    "#", "3",
    "$", "4",
    "%", "5",
    "^", "6",
    "&", "7",
    "*", "8",
    "(", "9",
    ")", "0",
    "_", "-",
    "+", "=",
    "{", "[",
    "}", "]",
    "|", "\",
    ":", ";",
    '"', "'",
    "<", ",",
    ">", ".",
    "?", "/"
)

^!v:: {
    clipText := StrReplace(A_Clipboard, "`r`n", "`n")
    if (clipText = "") {
        ToolTip("Clipboard is empty")
        SetTimer(() => ToolTip(), -1500)
        return
    }

    KeyWait("Ctrl")
    KeyWait("Alt")
    KeyWait("Shift")
    SendEvent("{Blind}{Ctrl Up}{Alt Up}{Shift Up}")
    Sleep(100)

    for char in StrSplit(clipText) {
        code := Ord(char)
        if ShiftMap.Has(char) {
            baseKey := ShiftMap[char]
            SendEvent("{Shift Down}")
            Sleep(10)
            SendEvent("{Text}" baseKey)
            Sleep(10)
            SendEvent("{Shift Up}")
        } else if (code >= 65 && code <= 90) {
            baseKey := StrLower(char)
            SendEvent("{Shift Down}")
            Sleep(10)
            SendEvent("{Text}" baseKey)
            Sleep(10)
            SendEvent("{Shift Up}")
        } else {
            SendText(char)
        }
        Sleep(15)
    }
}
