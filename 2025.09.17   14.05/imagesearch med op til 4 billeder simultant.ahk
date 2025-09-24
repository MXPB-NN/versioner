

; Termination of script with Ctrl + Escape
^ESC:: ExitApp
;Check correct scale
; Reload script. Useful for when programming
~^s::
{
    Sleep 100
    Reload
    return
}

global scale100path := "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\koderod\screenshots\"


searchImages4(imagePath1, imagePath2, imagePath3, imagePath4, similarity, offsetX, offsetY, loopCount, sleepDuration, doMouseMove := true)
{
    found := false
    imagePaths := [imagePath1, imagePath2, imagePath3, imagePath4]
    totalImages := imagePaths.Length

    Loop loopCount
    {
        currentIndex := Mod(A_Index - 1, totalImages) + 1
        imagePath := imagePaths[currentIndex]
        imageName := StrSplit(imagePath, "\\")[-1]
        ToolTip "Loop: " A_Index "`nLooking for: " imageName, 50, 60

        try {
            if ImageSearch(&ImageX, &ImageY, 0, 0, A_ScreenWidth, A_ScreenHeight, "*" similarity " " imagePath) {
                ToolTip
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
    ToolTip
    return found
}


^2::
{
    if searchImages4(scale100path "nr1", scale100path "nr2", scale100path "nr3", scale100path "nr4", 100, 0, 0, 100, 1, true)
    {
        MsgBox "found"
    }
    else 
    {
        MsgBox "sdf"
    }
}
