#Include %A_ScriptDir%\Hotstrings.ahk

^2::Reload
^Esc::ExitApp

~^s:: {
    Sleep 100
    Reload
    return
}


!<::
{Send "AbandonAbilityAbout{Enter}"
return
}


søgognaviger(Input)
{
    Send "^f"
    Sleep 150
    send (input)
    sleep 150
    send "{Escape}"
    sleep 150
}


global investigationdate := "21-Aug-2025"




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





^y::
{   
Sleep 500
imagePath := A_ScriptDir . "\screenshots\Reliance - test til Heidi.png"
    if !searchImage(imagePath, 75, 15, 4, 40, 100)
    {
        MsgBox "Ikke fundet :-("
        return
    }
    MsgBox "Her! :-)"
return
}


^3::
{
    Sleep 500

    imagePath := A_ScriptDir . "\screenshots\prepare product heirarchy.png"
    if !searchImage(imagePath, 60, 15, 4, 40, 100)
    {
        MsgBox "not found"
        return
    }
    Click
    Sleep 500

    imagePath := A_ScriptDir . "\screenshots\prepare product heirachy - loaded.png"
    if !searchImage(imagePath, 50, 15, 4, 40, 100)
    {
        MsgBox "not found"
        return
    }
    Sleep 100

    imagePath := A_ScriptDir . "\screenshots\Lookup product heiracrhy.png"
    if !searchImage(imagePath, 60, 14, 10, 40, 100)
    {
        MsgBox "not found2"
        return
    }
    Sleep 50
    Click

    imagePath := A_ScriptDir . "\screenshots\Lookup product heiracrhy - loaded.png"
    if !searchImage(imagePath, 70, 5, 5, 40, 100)
    {
        MsgBox "not found2"
        return
    }
    Click

    Loop 8
    {
        imagePath := A_ScriptDir . "\screenshots\uni-nr.png"
        if searchImage(imagePath, 140, 5, -20, 1, 10)
        {
            Click
            Sleep 50

            imagePath := A_ScriptDir . "\screenshots\Lookup product heiracrhy - OK button.png"
            if searchImage(imagePath, 130, 5, 20, 1, 10)
            {
                Click
                Sleep 50
            }

            imagePath := A_ScriptDir . "\screenshots\drilldown loaded.png"
            if searchImage(imagePath, 130, 5, 20, 100, 100)
            {
                Sleep 500
                Click
                Sleep 800

                imagePath := A_ScriptDir . "\screenshots\batch heiracrhy - duplicate levels check.png"
                if searchImage(imagePath, 130, 5, 20, 10, 10)
                {
                    MsgBox "duplicate drilldown"
                }
                else
                {
                    Send "^+s"
                    Sleep 1000

                    imagePath := A_ScriptDir . "\screenshots\drilldown loaded.png"
                    if !searchImage(imagePath, 50, 5, 20, 100, 10)
                    {
                        MsgBox "sagen er gemt efter drilldown not found"
                    }

                    Sleep 200
                    søgognaviger("al inv")
                    Click

                    imagePath := A_ScriptDir . "\screenshots\visual investigation.png"
                    if !searchImage(imagePath, 130, 5, 30, 10, 10)
                    {
                        MsgBox "visual investigation not found"
                    }
                    Click
                }
                break
            }
        }
        else
        {
            imagePath := A_ScriptDir . "\screenshots\drilldown pil.png"
            if searchImage(imagePath, 20, 5, 3, 12, 10)
            {
                Click
                Sleep 10
            }
            else
            {
                break
            }
        }

        Sleep 40
    }
}





;udfyld manufacturing site
^+v:: {
søgognaviger("d pro")
    A_Clipboard := ""
       ; Hvis Koriyama er man. site
    imagePath := A_ScriptDir . "\screenshots\er koriyama udfyldt.png"
    if searchImage(imagePath, 30, 0, 0, 5, 10)
    {send "^3"
    return
    }

    ; Hvis et batch er flagged og WARNING er noteret;
    imagePath := A_ScriptDir . "\screenshots\warning - flagged batch.png"
    if searchImage(imagePath, 30, 0, 0, 5, 10)
    {MsgBox "Flagged Batch"
    return
    }
    


    ; Kigger efter expiration date
    imagePath := A_ScriptDir . "\screenshots\expiration date.png"
    if !searchImage(imagePath, 38, 30, 17, 10, 50)
    {
        MsgBox "not found"
        return
    }

    Click 2
    Sleep 50
    Send("^c")
    sleep 50
    text := Trim(A_Clipboard)
    A_Clipboard := ""

    if (text = "")
    {
        ; Prøv at hente batch number

        imagePath := A_ScriptDir . "\screenshots\batch number value.png"
        if !searchImage(imagePath, 40, 10, 17, 10, 50)
        {
            MsgBox "batch number value not found"
            return
        }
        Click 2
        Sleep 50
        Send("^c")
        ClipWait 1
        text := Trim(A_Clipboard)
        A_Clipboard := ""

        if (text = "UNKNOWN")
        {
            imagePath := A_ScriptDir . "\screenshots\Responsible man site.png"
            if !searchImage(imagePath, 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                Click
                Sleep 100
                Send "kn"
                Sleep 100
                Send "{Enter}"
                
        }
        else if (text != "UNKNOWN")
            MsgBox "invalid batch number"
    }
    else
    {
        ; Prøv at hente batch number
        imagePath := A_ScriptDir . "\screenshots\batch number value.png"
        if !searchImage(imagePath, 40, -40, 17, 10, 50)
        {
            MsgBox "batch number value not found"
            return
        }
        Click 2
        Sleep 50
        Send("^c")
        ClipWait 1
        text := Trim(A_Clipboard)
        A_Clipboard := ""

        if (text = "")
        {
            MsgBox "ikke noget batch loaded"
        }
        else
        {
            ;if InStr (A_Clipboard)
            ;PAR1180 and RZFFE55.

            if InStr(text, "PAR1180")
            {
                MsgBox "flagged batch, se mail fra DRHQ 30.06"
                return
            }
            else if InStr(text, "RZFFE55")
            {
                MsgBox "flagged batch, se mail fra DRHQ 30.06"
                return
            }
            ; 2. Tjek for 6-8 karakterer og 2.-3. er "FG"
            else if (RegExMatch(text, "^.{6,8}$") && (SubStr(text, 2, 2) = "FG" || SubStr(text, 2, 2) = "T6"))

            {
                if !searchImage("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                Click 3
                Sleep 100
                Send "char"
                Sleep 100
                Send "{Enter}"
                Sleep 100
                send "^3"
            }
            else if (RegExMatch(text, "^.{6,8}$") && SubStr(text, 2, 2) = "C7")

            {
                if !searchImage("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                Click 3
                Sleep 100
                Send "rl"
                Sleep 100
                Send "{Enter}"
                Sleep 100
                send "^3"
            }
            ; kig efter xVGxxxx tianjin
            else if (RegExMatch(text, "^.{6,8}$") && SubStr(text, 2, 2) = "VG")

            {
                if !searchImage("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                Click 3
                Sleep 150
                Send "tian"
                Sleep 150
                Send "{Enter}"
                Sleep 100
                send "^3"
            }
            ;   Checker efter Tianjin sager (202xxxxxxxx)
            else if (RegExMatch(text, "202\d{3,6}[A-Za-z0-9]*"))

            {
                if !searchImage("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                sleep 100
                Click 3
                Sleep 150
                Send "tian"
                Sleep 150
                Send "{Enter}"
                Sleep 100
                send "^3"
            }
            ; 3. Tjek for 6-8 karakterer og 2.-3. er "ZF"
            else if (RegExMatch(text, "^.{6,8}$") && SubStr(text, 2, 2) = "ZF")
            {
                if !searchImage("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                Click 3
                Sleep 100
                Send "clay"
                Sleep 100
                Send "{Enter}"
                Sleep 100
                send "^3"
            }
            else if (RegExMatch(text, "^.{6,8}$") && SubStr(text, 2, 2) = "P5")
            {
                if !searchImage("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                Click 3
                Sleep 100
                Send "hill"
                Sleep 300
                Send "{Enter}"
                Sleep 100
                send "^3"
            }
            
            else if (RegExMatch(text, "^.{6,8}$") && SubStr(text, 2, 2) = "AR")
            {
                if !searchImage("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                Click 3
                Sleep 100
                Send "rock"
                Sleep 100
                Send "{Enter}"
                Sleep 100
                send "^3"
            }
            else if (RegExMatch(text, "^.{6,8}$") && SubStr(text, 2, 2) = "E6")
            {
                if !searchImage("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                Click 3
                Sleep 100
                Send "hjør"
                Sleep 100
                Send "{Enter}"
                Sleep 100
                send "^3"
            }
            else if (RegExMatch(text, "^.{6,8}$") && SubStr(text, 2, 2) = "S7")
            {
                if !searchImage("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
                ; Sikrer fokus
                Click 3
                Sleep 100
                Send "nip"
                Sleep 100
                Send "{Enter}"
                Sleep 100
                send "^3"
            }
        }
    }
    return
}


^r::
{
    
if !searchImage("H:\screenshots\test.png", 40, 30, 37, 10, 50)
    ; Kigger efter expiration date
    {
        MsgBox "not found"
        return
    }
    MsgBox "found"
return
}


