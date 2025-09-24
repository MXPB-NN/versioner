#Requires AutoHotkey v2.0+

^ESC:: ExitApp ; Luk applikationen
~^s:: ; Genindlæs scriptet
{
    Sleep 100
    Reload
    return
}

searchImage2(imagePath, similarity, offsetX, offsetY, loopCount, sleepDuration, doMouseMove := true)
{
    found := false
    imageName := StrSplit(imagePath, "\\")[-1]  ; Hent kun filnavnet
    Loop loopCount
    {
        ToolTip "Loop: " A_Index "`nLooking for: " imageName, 50, 60  ; Tooltip always at x=50, y=60
        try {
            if ImageSearch(&ImageX, &ImageY, 0, 0, A_ScreenWidth, A_ScreenHeight, "*" similarity " " imagePath) {
                ToolTip  ; Fjern tooltip
                if doMouseMove
                    MouseMove ImageX + offsetX, ImageY + offsetY
                found := true
                break
            }
        } catch Error {
            ; Ignorer fejl
        }
        Sleep sleepDuration
    }
    ToolTip  ; Fjern tooltip efter loop
    return found
}


create_investigation() {
    ; Opret midlertidig fil fra base64 data
    base64Image := "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAADsAAAAFCAYAAAD7VZRuAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAAF6SURBVDhPtZTRK0NxFMfPvG3ebE9qJkVK8qJmMX+AJF68eJO84CqeFB542AtlGy/yJ6iZUN60O9151WQhbdejixTt8ep7/I7ubuvGyqd+nfP7/s7vnJ3zu81HS6s2KayNFXqtVqkrsaOU/yM7PUVjPd00vHdA+mNFqY3x+1xoVi3r49O+e7ZqfFgA647BAtniLfvQBdEkRkjrBVvLnKrdN7I3yibH464gORHjzoU4d65kzmAr9Z3nTarlunSGghRaT9Bu/oqCzQFKT4zSZdlkHWAPti7yZGiz1OL3k295jRaPznjSWjzGUwfQj29KND8UpZRusA/wGtgL8Y4I38U57jhBDdELlSeOc+c6vC6yD5ArOT7yc8ez2XvrpcYCNAbQaH+4lc/w6WAAGIi9vckFADTz7Z196PKpeTHZ18tW6pyXHtiCWGqfLXINRMLse+HO5dlsPdAYGkSjKOj8MdAxQVkLmRNe8IXc3Ay/eCPgP2WwvY3z4WX/BtEXxftPIguKYgAAAAAASUVORK5CYII="
    
    ; Korrigeret syntaks til at gemme base64 som billede fil
    FileAppend, base64Image, A_Temp "\Create Investigation.png"
    
    ; Sti til billedet
    exePath := A_ScriptDir
    imagePath := A_Temp "\Create Investigation.png"  ; Dette er korrekt nu
    
    if !searchImage2(imagePath, 70, 52, 3, 1, 1, true) {
        MsgBox("hi")
    } else {
        if !searchImage2(imagePath, 70, 52, 3, 100, 50, true) {
            MsgBox("not found")
            return
        }
        Click
    }
    
    ; (Valgfrit) Slet den midlertidige fil efter brug
    FileDelete, A_Temp "\Create Investigation.png"

    return
}

^i::create_investigation() ; Hotkey til at starte undersøgelsen
