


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

global scale100path := "H:\screenshots\scale 100\"
global scale125path := "H:\screenshots\scale 125\"
searchImage3(imagePath1, imagePath2, similarity, offsetX, offsetY, loopCount, sleepDuration, doMouseMove := true)
{
    found := false
    imageName1 := StrSplit(imagePath1, "\\")[-1]  ; Hent kun filnavnet for billede 1
    imageName2 := StrSplit(imagePath2, "\\")[-1]  ; Hent kun filnavnet for billede 2

    Loop loopCount
    {
        ; Visk tooltip for at give brugerinformation om hvilket billede der søges efter baseret på loop-nummeret
        if Mod(A_Index, 2)  ; Hvis A_Index er ulige (1, 3, 5, ...)
        {
            ToolTip "Loop: " A_Index "`nLooking for: " imageName1, 50, 60
            imagePath := imagePath1  ; Brug første billede
        }
        else  ; Hvis A_Index er lige (2, 4, 6, ...)
        {
            ToolTip "Loop: " A_Index "`nLooking for: " imageName2, 50, 60
            imagePath := imagePath2  ; Brug andet billede
        }

        ; Søg efter billedet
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
        Sleep sleepDuration  ; Vent før du skifter til det næste billede
    }
    ToolTip  ; Fjern tooltip efter loop
    return found
}


^3::
{
    if !searchImage3(scale100path "Create Investigation.png", scale125path "Create Investigation.png", 100, 10, 45, 120, true)  ; Opdateret til at tage begge billeder som argumenter
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "Billedet blev ikke fundet."
        return  ; Stop scriptet her
    }
    return
}



Scalechecker()
{
    global masterpath  ; Erklær masterpath som global

    scale := GetScaleFactor()
    if (scale = 100) {
        MsgBox "scale is 100"
        masterpath := "H:\screenshots scale 100"
    } 
    else if (scale = 125) {
        MsgBox "scale is 125"
        masterpath := "H:\screenshots scale 125"
    }
}

GetScaleFactor() {
    hDC := DllCall("GetDC", "ptr", 0, "ptr")
    dpi := DllCall("GetDeviceCaps", "ptr", hDC, "int", 88)  ; LOGPIXELSX
    DllCall("ReleaseDC", "ptr", 0, "ptr", hDC)
    return Round(dpi / 0.96)
}

^2::
{
   Scalechecker()  ; Sørg for at kalde funktionen for at opdatere masterpath baseret på skala
   MsgBox masterpath  ; Vis den globale variabels værdi
   return
}

