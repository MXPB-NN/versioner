^2::Reload
^Esc::ExitApp

~^s:: {
    Sleep 100
    Reload
    return
}


searchImage(imagePath, similarity, offsetX, offsetY, loopCount, sleepDuration)
{
    found := false
    imageName := StrSplit(imagePath, "\\")[-1]  ; Hent kun filnavnet
    Loop loopCount
    {
        ToolTip "Loop: " A_Index "`nLooking for: " imageName, 10, 10
        try {
            if ImageSearch(&ImageX, &ImageY, 0, 0, A_ScreenWidth, A_ScreenHeight, "*" similarity " " imagePath) {
                ToolTip
                MouseMove ImageX + offsetX, ImageY + offsetY
                found := true
                break
            }
        } catch Error {
            ; Ignorer fejl
        }
        Sleep sleepDuration
    }
    ToolTip
    return found
}



^e::
{
    ; Dynamisk sti baseret på scriptets placering
    imagePath := A_ScriptDir . "\screenshots\asd.png"

    if !searchImage(imagePath, 20, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    MsgBox "found"
}


^7::
{
    ; Dynamisk sti baseret på scriptets placering
    imagePath := A_ScriptDir . "\screenshots\Reliance - test til Heidi.png"

    if !searchImage(imagePath, 150, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    MsgBox "Fundet!"
}



