

global investigationdate := "02-Sep-2025"



searchImage2(imagePath, similarity, offsetX, offsetY, loopCount, sleepDuration, doMouseMove := true)
{
    found := false
    imageName := StrSplit(imagePath, "\\")[-1]  ; Hent kun filnavnet
    Loop loopCount
    {
        ToolTip "Loop: " A_Index "`nLooking for: " imageName, 10, 10
        try {
            if ImageSearch(&ImageX, &ImageY, 0, 0, A_ScreenWidth, A_ScreenHeight, "*" similarity " " imagePath) {
                ToolTip
                ; Konverter parameteren til en ægte boolsk værdi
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


Scalechecker()
{
scale := GetScaleFactor()
if (scale != 100) {
    MsgBox "⚠️ 'Display Scaling' is set to " scale "% on the main screen.`n`nTo use this program, change 'Scale' to 100%:`n1. Open *Settings* → *System* → *Display*`n2. Set *Scale* to *100%* under *Scale and layout*`n3. Repeat step 2 for each connected monitor.`n4. Restart the program after applying changes.`n`nProgram terminated."
} else {
}
GetScaleFactor() {
    hDC := DllCall("GetDC", "ptr", 0, "ptr")
    dpi := DllCall("GetDeviceCaps", "ptr", hDC, "int", 88)  ; LOGPIXELSX
    DllCall("ReleaseDC", "ptr", 0, "ptr", hDC)
    return Round(dpi / 0.96)
}
}




CopyAll()
{
    Send("^a")
    sleep 50
    Send("^c") 
    Sleep 50
}
tap10sec()
{
    send "{Tab}"
    sleep 30
}

CopyClipboard()
{
    A_Clipboard := ""
    send "^c"
    ClipWait 1
}



CopyClipboardCoordinates()
{
    
    MouseGetPos &xpos, &ypos
    A_Clipboard := "click " xpos ", " ypos
return
}



nyt_sampleID()
{
    if !Activate_GloW() {
    return
    }
    myGui.Hide()
    søgognaviger("ate com")
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\sample tracking log.png", 100, 10, 45, 120, 50, true)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "fodasdrkert side"
        return  ; Stop scriptet her
    }
    Sleep 100
    Click
    Sleep 800
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\luk comments pil.png", 40, 8, 10, 120, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "fodasdrkert side"
        return  ; Stop scriptet her
    }
    Click
    
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\tick copy box.png", 80, 20, 0, 120, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "fodasdrkert side"
        return  ; Stop scriptet her
    }
    Click
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\copy records.png", 80, 0, 0, 120, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "fodasdrkert side"
        return  ; Stop scriptet her
    }
    Click
    sleep 200
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld afsender sample id.png", 30, 20, 20, 120, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "fodasdrkert side"
        return  ; Stop scriptet her
    }
    Click
    Sleep 200
    send "ccc"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\ccc admin søg.png", 80, 0, 0, 120, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "fodasdrkert side"
        return  ; Stop scriptet her
    }
    send "{Enter}"
    Sleep 100
    send "{Tab 3}"
    return
}



;drilldown pil er i bund.png
;drilldown pil er ikke i bund.png
BatchDrilldown()
{
    if !Activate_GloW() {
    return
    }
;Try to find the Lookup Product Hierarchy image first
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Lookup product heiracrhy.png", 60, -5, 14, 1, 1)
    {
        ;If Lookup Product Hierarchy cannot be found, click "Prepare product heirarchy"
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\prepare product heirarchy.png", 125, 15, 4, 100, 50)
        {
            MsgBox "Prepare product heirarchy not found"
            return
        }
        sleep 100
        Click
        Sleep 500

    }
; If "prepare product heirarchy" has allready been clicked, click "Lookup product heiracrhy"
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Lookup product heiracrhy.png", 85, -5, 14, 100, 50)
    {
        MsgBox "Lookup product heiracrhy not found"
        return
    }
    Sleep 100
    Click

    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Lookup product heiracrhy - loaded.png", 70, 5, 5, 40, 100)
    {
        MsgBox "not found2"
        return
    }
    Click
    Loop 20
    {
        if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\uni-nr.png", 140, 5, -20, 1, 1)
        {
            Click
            Sleep 50

            if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Lookup product heiracrhy - OK button.png", 130, 5, 20, 1, 10)
            {
                Click
                Sleep 50
            }

            if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\drilldown loaded.png", 130, 5, 20, 100, 100)
            {
                Sleep 500
                Click
                Sleep 800

                ; Tjek for duplicate levels
                if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\batch heiracrhy - duplicate levels check.png", 130, 5, 20, 10, 10)
                {
                    MsgBox "duplicate drilldown"
                }
                else
                {
                    
                    Send "^+s"
                    Sleep 1000
                    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\drilldown loaded.png", 50, 5, 20, 100, 10)
                {
                    MsgBox "sagen er gemt efter drilldown not found"
                }
                    Sleep 200
                        søgognaviger("al inv")
                    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\visual investigation.png", 130, 5, 85, 20, 10)
                    {
                    MsgBox "visual investigation not found"
                }
                Click
                }
                break
            }
        }
        else if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\drilldown pil.png", 20, 5, 3, 1, 1)
        {
            Click
            Sleep 10
        }
        
        else if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\drilldown pil er ikke i bund.png", 20, 5, 20, 1, 1)
        {
            Click 4
        }

        else
        {
            ToolTip "Drilldown incomplete. Please perform batch drilldown manually."
            Sleep 3000
            ToolTip
            break
        }

        Sleep 40
    }
}

^g::
{
if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\drilldown pil er ikke i bund.png", 20, 5, 20, 12, 10)
        {
            Click
        }

    MsgBox "not"
}

UdfyldManufacturingSite()
{
    if !Activate_GloW() {
    return
    }
søgognaviger("created by")
søgognaviger("d pro")
    A_Clipboard := ""
       ; Hvis Koriyama er man. site
    if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\er koriyama udfyldt.png", 20, 0, 0, 5, 10)
    {send "^3"
    return
    }

    ; Hvis et batch er flagged og WARNING er noteret;
    if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\warning - flagged batch.png", 30, 0, 0, 5, 10)
    {MsgBox "Flagged Batch"
    return
    }
    


    ; Kigger efter expiration date
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\expiration date.png", 38, 30, 17, 10, 50)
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

        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\batch number value.png", 40, 10, 17, 10, 50)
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
            if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\batch number value.png", 40, -40, 17, 10, 50)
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
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 40, 30, 37, 10, 50)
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



pw()
{Send "AbandonAbilityAbout{Enter}"
return
}


søgognaviger(Input)
{
    Send "^f"
    Sleep 200
    send (input)
    sleep 200
    send "{Escape}"
    sleep 200
}


ComplaintCodesChecker()
{
    if !Activate_GloW() {
    return
    }
    ClipSaved := ClipboardAll()
    A_Clipboard := "" 
    Send("^a")
    sleep 50
    Send("^c")
    sleep 50
    Click ;fjern markering fra site 
    sleep 350
    Errorlevel := !ClipWait(0.5) ; Wait for the clipboard to contain data
    clipboardContent := A_Clipboard
    clipboardContent := StrLower(clipboardContent)
    words := ["Connectivity : Data transfer", "Device washer/disc/gap", "Design related", "Fake product", "Mix-up", "Missing container/device/needle", "Sticker/label on packaging material", "Confusing text or instruction", "Font Size", "Incorrect or missing", "Quality and smearing", "Scanning", "Component : Outer needle cap", "braille", "Packaging : label on container/device", "packaging : Sticker/label", "print : incorrect or missing", "print : scanning", "Contamination solid", "Alu cap", "code top", "glass bead", "death", "dead", "design related", "poor compatibility", "white solid matter", "expired product received by customer", "Leaflet/instruction", "Shipper box", "font size"]
    foundWords := []
    for index, word in words
    {
        if (InStr(clipboardContent, word))
        {
            foundWords.Push(word)
        }
    }
    if (foundWords.Length != 0 ? foundWords.Length : "")
    {
        foundWordsList := ""
        for index, word in foundWords
        {
            foundWordsList .= word . "`n"
        }
        MsgBox("Check the following words for specific complaint codes:`n" foundWordsList)
    }
    else
    {
        MsgBox("Specifikke complaint codes : CLEAR")
    }

    ; Restore the original clipboard content
    A_Clipboard := ClipSaved
    ClipSaved := "" ; Clear the saved clipboard variable
Return
}

SensitiveDataChecker()
{
    if !Activate_GloW() {
    return
    }
    ClipSaved := ClipboardAll()                         ; Gem værdien af clipboard i en variabel ClipSaved
    A_Clipboard := "" 
    Send("^a")                                          ; Kopier alt indholdet på siden
    sleep 50
    Send("^c")
    sleep 50
    Click                                               ;fjern markering fra site 
    sleep 350
    Errorlevel := !ClipWait(0.5)                        ; Wait for the clipboard to contain data
    clipboardContent := A_Clipboard
    clipboardContent := StrLower(clipboardContent)      ; List ordene der skal søges efter
    words := ["age", "weight", "address", "height", "kilo", "kg", "years", "old", ".png", "jpeg", ".jpg", "jfif", "mp4", "png", "bacteria", "mix-up", "mixed up", "Dear", "Health Authority name"]
    foundWords := []
    for index, word in words
    {
        if (InStr(clipboardContent, word))
        {
            foundWords.Push(word)
        }
    }
    if (foundWords.Length != 0 ? foundWords.Length : "")
    {
        foundWordsList := ""
        for index, word in foundWords
        {
            foundWordsList .= word . "`n"               ; Generer en beskedboks med de fundne ord
        }
        MsgBox("Check the following words for Personal Information:`n" foundWordsList)
    }
    else
    {                                                   ; Generer en beskedboks hvis ingen ord er fundet
        MsgBox("Personal information : CLEAR")
    }

                                                        
    A_Clipboard := ClipSaved                            ; Genopret værdien af Clipboard fra ClipSaved
    ClipSaved := ""                                     ; Slet værdien af ClipSaved
Return
}


BatchnumberChecker()
{
if !Activate_GloW() {
    return
    }
    Send "^f"
    Sleep 100
    Send "^v"
    Sleep 100
    Send "{Home}"
    sleep 100
    Send "{Right}"
    Sleep 100
    send "-"
    Sleep 100
    Send "{Right 4}"
    Sleep 100
    send "-"
    Sleep 100
    send "{Enter}"
    return
    }

NNInvestigator()
{
        if !Activate_GloW() {
        return
    }
    søgognaviger("ted by")
    sleep 200
    send "+!c"
    Sleep "2500"
    if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\NN investigator.png", 30, 0, 0, 100, 10)
        {
            Sleep 600
            Click 2
        }
    else 
        {
            MsgBox "Image not found"
            return
        }
    Send ("nn")
    Sleep 200
    send "{Enter}"
return 
}


global selectedKey := ""

sampleAmountforskel2(key1, inputKey, space := true) {
        if !Activate_GloW() {
        return
    }
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\assigned investigator is CCC.png", 70, 0, 0, 1, 1)
        {
        søgognaviger("ted by")
        }
    Sleep 100
    ;check assigned investigator is CCC
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\assigned investigator is CCC.png", 70, 0, 0, 100, 50)
        {
            MsgBox "CCC investgator not assigned"
            return
        }
    Click
    loop 6 {
    tap10sec
    }
    Sleep 100
    if space {
        send "{Space}"
    }
    loop 3 {
    tap10sec
    }    
    sleep 100
    send key1
    tap10sec
    Send inputKey
    sleep 200
    sleep 100
    
    ; Check that "Samples to investigate is filled"
    if searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\number of samples to investigate.png", 20, 52, 3, 3, 3)
        {
            MsgBox "Samples not filled"
            return
        }
    MsgBox "stop"
    send "+!i"
    sleep 40
    if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\phase dialog - investigation phase.png", 20, 52, 3, 120, 50)
    {
        MsgBox "not found"
        return
    }

    send "{Enter}"
    sleep 40

    if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\reopen ccc investigation.png", 60, 52, 3, 120, 50)
    {
        MsgBox "not found"
        return
    }
    Click
    if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\er jeg i en ny investigation.png", 20, 52, 3, 120, 50)
    {
        MsgBox "not found"
        return
    }
    send "^+b"
    if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\er jeg i en ny BTR.png", 100, 52, 3, 120, 50)
    {
        MsgBox "not found"
        return
    }
    CopyAll
    Sleep 100
    if InStr(A_Clipboard, "Batch Trend Report Alert Limit not exceeded")
    {
        A_Clipboard := ""
        send "^+c"
    
        if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\er jeg i en ny investigation.png", 20, 52, 3, 120, 50)
        {
            MsgBox "not found batch"
            return
        }
        søgognaviger("ccc inv")
        søgognaviger("initi")
        if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\Batch trend OK.png", 20, 1, 50, 120, 50)
        {
            MsgBox "not found"
            return
        }
        Click
        sleep 400
        if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\Batch trend OK - ticked.png", 130, 1, 50, 120, 50)
        {
            MsgBox "Batch trend OK - ticked.png not found"
            return
        }
        Sleep 10
        loop 20 { 
            tap10sec
        }
        send investigationdate
        tap10sec
        Sleep 1800
        Click
        søgognaviger("ty res")
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations conducted.png", 120, -52, 40, 100, 50)
        {
            MsgBox "Investigations conducted not found"
            return
        }
        Click
        return
    }
    else
    {
        søgognaviger("all ca")
        msgbox "stop op"
        return
    }
}

handleKey(key1, space := true) {
    ToolTip key1 " Samples to investigate. Enter amount of used samples (0-9)"
    
    ; Opret inputhook
    ih := InputHook("L1")
    ih.KeyOpt("{A-Z}", "E")  ; Tillad kun store bogstaver A-Z
    ih.KeyOpt("{0-9}", "E")  ; Tillad kun tal 0-9
    ih.Start()
    
    if (ih.Wait(5)) {  ; Vent i 5 sekunder
        newInput := ih.Input  ; Gem den nye indfangede tast
        ; Vis den valgte knap
        ToolTip key1 " samples to investigate. " newInput " used samples" 
        Sleep 1000  ; Pause for at vise tooltip
        ToolTip()  ; Fjern tooltip
        
        ; Kald funktionen med den indfangede tast og tilføj preLoopCount
        sampleAmountforskel2(key1, newInput, space)  
    } else {
        ToolTip "Ingen knap valgt" 
        Sleep 1000
        ToolTip()  ; Fjern tooltip
    }
    return
}


;!9::sampleAmount("9")
;!0::sampleAmount("0", 6, false) 
sampleAmount(key, preLoopCount := 6, space := true)
{
        if !Activate_GloW() {
        return
    }
    ;check assigned investigator is CCC
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\assigned investigator is CCC.png", 70, 0, 0, 100, 50)
        {
            MsgBox "CCC investgator not assigned"
            return
        }
    Click
    loop preLoopCount {
        Send "{Tab}"
    }
    if space {
        sleep 100
        send "{space}"
    }
    sleep 100
    loop 3 {
        tap10sec
    }
    send key
    tap10sec
    Send key
    sleep 200
    ; Check that "Samples to investigate is filled"
    if searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\number of samples to investigate.png", 20, 52, 3, 3, 3, false)
        {
            MsgBox "Samples not filled"
            return
        }
    MsgBox "stop"
    sleep 1000000
    send "+!i"
    sleep 40
    if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\phase dialog - investigation phase.png", 20, 52, 3, 120, 50, false)
    {
        MsgBox "not found"
        return
    }

    send "{Enter}"
    sleep 40

    if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\reopen ccc investigation.png", 60, 52, 3, 120, 50)
    {
        MsgBox "not found"
        return
    }
    Click
    if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\er jeg i en ny investigation.png", 20, 52, 3, 120, 50, false)
    {
        MsgBox "not found"
        return
    }
    send "^+b"
    if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\er jeg i en ny BTR.png", 100, 52, 3, 120, 50, false)
    {
        MsgBox "not found"
        return
    }
    CopyAll
    Sleep 100
    if InStr(A_Clipboard, "Batch Trend Report Alert Limit not exceeded")
    {
        A_Clipboard := ""
        send "^+c"
    
        if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\er jeg i en ny investigation.png", 20, 52, 3, 120, 50, false)
        {
            MsgBox "not found batch"
            return
        }
        søgognaviger("ccc inv")
        søgognaviger("initi")
        if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\Batch trend OK.png", 20, 1, 50, 120, 50)
        {
            MsgBox "not found"
            return
        }
        Click
        sleep 400
        if !searchImage2("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\Batch trend OK - ticked.png", 130, 1, 50, 120, 50, false)
        {
            MsgBox "Batch trend OK - ticked.png not found"
            return
        }
        Sleep 10
        loop 20 { 
            tap10sec
        }
        send investigationdate
        tap10sec
        Sleep 1800
        Click
        søgognaviger("ty res")
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations conducted.png", 120, -52, 40, 100, 50)
        {
            MsgBox "Investigations conducted not found"
            return
        }
        Click
        return
    }
    else
    {
        søgognaviger("all ca")
        msgbox "stop op"
        return
    }
}


Activate_GloW() {
    WinActivate("ahk_exe msedge.exe")
    WinWaitActive("ahk_exe msedge.exe")
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\check at glow er åbent.png", 70, 52, 3, 5, 5, false) {
        MsgBox "GloW not active"
        return false
    }
    return true
}


create_investigation() {
    if !Activate_GloW() {
        return
    }

    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Create Investigation.png", 70, 52, 3, 1, 1) {
        søgognaviger("hi")
        søgognaviger("ccc")
    }

    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Create Investigation.png", 70, 52, 3, 100, 50) {
        MsgBox "not found"
        return
    }

    Click
    return
}



UnknownBatchNoInvestigation()
{
        if !Activate_GloW() {
        return
    }
 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Responsible man site.png", 70, 52, 30, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click 2
    Sleep 100
    send "kn"
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\unknown manufacturing site søg.png", 70, 52, 30, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
    Sleep 100
    søgognaviger("c com")
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\No investigation.png", 100, 2, 18, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    Sleep 1500
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\No investigation ticked.png", 40, 2, 108, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    sleep 150
    send "sa"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no batch investigation søg.png", 70, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
    return
}



VurderSummary2()
{
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\naviger til casesummary indhold.png", 100, 0, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    sleep 100
    Click
    CopyAll
    ;evaluer indholdet af clipboard
    sleep 200
    søgognaviger("Approval data")

    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\naviger til casesummary modtagerfelt.png", 100, 0, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
; Hvis QP_TIAN er modtager:
    if RegExMatch(A_Clipboard, "202\d{3,6}[A-Za-z0-9]*")


{
    sleep 200
    send "qp_tian"
    sleep 200
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\qp_tian.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    sleep 200
    send "{Enter}"
}

; Hvis Clayton er modtager
if RegExMatch(A_Clipboard, "\wZF\w{4}")
{
        sleep 200
    send "qp clay"
    sleep 200
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\qp clay.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    sleep 200
    send "{Enter}"
}

; Hvis Værløse er modtager
if RegExMatch(A_Clipboard, "\wC7\w{4}")
{
    sleep 200
    send "rm no"
    sleep 200
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\qp biopharm norditropin.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    sleep 200
    send "{Enter}"
}

; Hvis Hillerød er modtager (QP DFP)
if RegExMatch(A_Clipboard, "\wP5\w{4}")
{
        sleep 200
    send "ite de"
    sleep 50
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\qp dfp site denmark.png", 100, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    Sleep 200
    send "{Enter}"
}

; Hvis Chartres er modtager
if RegExMatch(A_Clipboard, "\w(H7|T6|A7|FG)\w{4}")
{
        sleep 200
    send "qp chart"
    sleep 200
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\qp chartres.png", 100, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    sleep 200
    send "{Enter}"
}

; Hvis PCI Rockford er 
if RegExMatch(A_Clipboard, "\wAR\w{4}")
{
        sleep 200
    send "qp novo"
    sleep 200
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\qp novonorm.png", 100, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    sleep 200
    send "{Enter}"
}

; Hvis QP needles  
if RegExMatch(A_Clipboard, "(\w(E6|S7)\w{4})|(?i:NovoFine)")
{
    Sleep 200
    Send "qp nee"
    Sleep 200
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\qp needles.png", 100, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    Sleep 200
    Send "{Enter}"
}

loop 5
if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\slet inv numre i summary.png", 100, 10, 0, 1, 5)
    {
    sleep 100
    Click
    send "{Left 1}"
    Sleep 100
    send "+{Right 12}"
    Sleep 100
    send "{BackSpace}"
    }
return
}


approve()
{
    result := Approval()
    if result = "ok"
        Verifyy()
        send "+!y"
        VurderSummary
        sleep 1000
        VurderSummary2
    return
}



Approval()
{
    Sleep 100
    Send "+!v"
    Sleep 1000
    Send "{Enter}"
    if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\approval red box checker.png", 20, 52, 3, 30, 50)
    {
        MsgBox "Evaluate eller flere investigations"
        return  ; Stop scriptet her
    }
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\reopen case after approval.png", 10, 22, 0, 100, 50)
    {
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\genåben sag.png", 10, 52, 3, 100, 50)
    {
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Send "+!p"
    return "ok"  ; signalerer at Approval() blev gennemført

}


VerifyCommon(imagePath1, imagePath2, imagePath3)
{

sleep 200
    ; Finder og klikker på den relevante subform (1-5 afhængigt af kald)
    if !searchImage2(imagePath1, 80, 52, 85, 100, 50)
    {
        MsgBox "not found2"
        return
    }
    Click
    Sleep 200
    søgognaviger("result code")
    Send "{PgDn}"
    Sleep 500

    ; Finder 'Investigations Verified' sektionen
    if !searchImage2(imagePath2, 80, -6, 78, 100, 50)
    {
        MsgBox "not found3"
    }

        Sleep 300
        Click
        Sleep 100
        Send "{PgUp}" 6
        Sleep 100
        Send "{PgUp}" 6
        Sleep 100
        Send "{PgUp}" 6
        Sleep 100
        Send "{PgUp}" 6
        Sleep 300

    ; Bekræfter at subform stadig er åben
    if !searchImage2(imagePath3, 100, 52, 85, 100, 50)
    {
        MsgBox "not found4"
        return
    }

    sleep 200
    Click

    return
}
Verify1()
{
    VerifyCommon("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 1.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations Verified 2.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 1.png")
}
Verify2()
{
    VerifyCommon("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 2.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations Verified 2.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 2.png")
                 Verify1
}
Verify3()
{
    VerifyCommon("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 3.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations Verified 2.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 3.png")
                 Verify2
}
Verify4()
{
    VerifyCommon("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 4.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations Verified 2.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 4.png")
                 Verify3
}
Verify5()
{
    VerifyCommon("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 5.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations Verified 2.png",
                 "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben subform 5.png")
                 Verify4

}
verifyy()
{

if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\sikre at jeg er i product tab.png", 80, 0, 20, 120, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "fodasdrkert side"
        return  ; Stop scriptet her
    }
    Sleep 100
    CopyAll()
    Sleep 100
    Click

    if InStr(A_Clipboard, "[5]")
    {
        A_Clipboard := ""
        Tooltip "5 appears"
        SetTimer () => ToolTip(), -5000
        Verify5()
    }
    else if InStr(A_Clipboard, "[4]")
    {
        A_Clipboard := ""
        Tooltip "4 appears"
        SetTimer () => ToolTip(), -5000
        Verify4()
    }
    else if InStr(A_Clipboard, "[3]")
    {
        A_Clipboard := ""
        Tooltip "3 appears"
        SetTimer () => ToolTip(), -5000
        Verify3()
    }
    else if InStr(A_Clipboard, "[2]")
    {
        A_Clipboard := ""
        Tooltip "2 appears"
        SetTimer () => ToolTip(), -5000
        Verify2()
    }
    else if InStr(A_Clipboard, "[1]")
    {
        A_Clipboard := ""
        Tooltip "1 appears"
        SetTimer () => ToolTip(), -5000
        Verify1()
    }
    else
    {
        msgbox "forkert side5"
    }
    return
}




VurderSummary()
{
  
 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\er jeg i case summary.png", 30, 52, 3, 120, 50)
    {
        MsgBox "ikke i summary site"
        return  ; Stop scriptet her
    }

 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\vurder summary.png", 10, 52, 3, 6, 50)
    {
        ; Hvis billedet IKKE blev fundet
        send "{Tab}"
        Sleep 100
        send "{Space}"
        ToolTip "reply"
        sleep 200
        ToolTip
        return  ; Stop scriptet her
    }

    ; Hvis billedet BLEV fundet, fortsæt her
    
    send "{space}"

    ToolTip "alm svar"
    sleep 200
    ToolTip
    return
}

OpenNewCaseFromExcel()
{
    if !Activate_GloW() {
    return
    }
    sleep 250
    WinActivate("ahk_class XLMAIN")
    sleep 250    
    send "{LAlt}"
    sleep 350
    send "{h}"
    sleep 350
    send "{h}"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\red filler.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    sleep 350
    click
    Sleep 350
    send "{Down}"
    Sleep 100
    CopyClipboard
    sleep 300
    WinActivate("ahk_exe msedge.exe")
    Sleep 100


if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\indtast nyt casenummer i glow.png", 10, 50, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    sleep 200
    Click 3
    ;
    sleep 200
    send "^v"
    sleep 200
    send "{Enter}"
    sleep 400



if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben ny sag.png", 10, 22, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click


 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\genåben sag.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    ; Hvis billedet Ikke BLEV fundet, fortsæt her

    Send "+!p"
;
 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\åben product tap.png", 20, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
        
return
}







;#region Gui




#Requires AutoHotkey v2.0
global timerRunning := true

; === VIS/SKJUL GUI ===
WatchForImage() {
    global myGui, timerRunning
    if !timerRunning
        return

    imagePath := "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigation results.png"
    foundX := 0, foundY := 0
    try {
        found := ImageSearch(&foundX, &foundY, 0, 0, A_ScreenWidth, A_ScreenHeight, "*60 " imagePath)
        if found {
            screenWidth := A_ScreenWidth
            screenHeight := A_ScreenHeight
            guiWidth := 500
            guiHeight := 400
            xPos := (screenWidth - guiWidth) // 2 + 800
            yPos := (screenHeight - guiHeight) // 2 - 300
            myGui.Show("x" xPos " y" yPos)
            timerRunning := false
        }
    } catch {
        ToolTip("Fejl i ImageSearch")
    }
}


SetTimer(WatchForImage, 1000)

; === GUI SETUP ===
myGui := Gui("+AlwaysOnTop +Resize", "NovoBot Ultra Max Pro 11")
myGui.SetFont("s10")
myGui.Add("Text", "200", "")  ; Udvider GUI'en

; === VISUAL SECTION ===
myGui.SetFont("s16")
myGui.Add("Text", , "Visual")
myGui.SetFont("s10")
chkVisual := myGui.Add("CheckBox", "vchkVisual", "Visual")
chkVisualFunc := myGui.Add("CheckBox", "vchkVisualFunc", "Visual and functional")
chkNeedleFlow := myGui.Add("CheckBox", "vchkNeedleFlow", "Needle - Flow")

; === LOOKUP TEXT SECTION ===
myGui.SetFont("s16")
myGui.Add("Text", , "Lookup Text")
myGui.SetFont("s10")
chkUsedUp := myGui.Add("CheckBox", "vchkUsedUp", "Ft : used up")
chkDevNorm := myGui.Add("CheckBox", "vchkDevNorm", "Device : normal")
chkDevNormGap := myGui.Add("CheckBox", "vchkDevNormGap", "Device : normal : Gap")
chkDevNormAir := myGui.Add("CheckBox", "vchkDevNormAir", "Device : normal : Air")
chkNoLeakage := myGui.Add("Checkbox", "vchkNoLeakage", "No Leakage")
chkEmptyPartly := myGui.Add("Checkbox", "vchkEmptyPartly", "Empty / Partly empty")
chkPhotoVideo := myGui.Add("Checkbox", "vchkPhotoVideo", "Photo / Video")


; === RESULT CODE SECTION ===
myGui.SetFont("s16")
myGui.Add("Text", , "Result Code")
myGui.SetFont("s10")
chkDrug := myGui.Add("CheckBox", "vchkDrug", "Normal drug")
chkDevice := myGui.Add("CheckBox", "vchkDevice", "Normal device")
chkAir := myGui.Add("CheckBox", "vchkAir", "Air")
chkBulging := myGui.Add("Checkbox", "vchkBulging", "Bulging Rubber Membrane")
chkNoSampleDrug := myGui.Add("Checkbox", "vchkNoSampleDrug", "No Sample - Drug")
chkNoSampleDevice := myGui.Add("Checkbox", "vchkNoSampleDevice", "No Sample - Device")
chkNoAdditionalDrug := myGui.Add("Checkbox", "vchkNoAdditionalDrug", "No Additional - Drug")
chkNoAdditionalDevice := myGui.Add("Checkbox", "vchkNoAdditionalDevice", "No Additional - Device")
chkWasherGap := myGui.Add("Checkbox", "vchkWasherGap", "Washer / Gap")
chkNoExaminationDrug := myGui.Add("Checkbox", "vchkNoExaminationDrug", "X No Examination possible - Drug")
chkNoExaminationDevice := myGui.Add("Checkbox", "vchkNoExaminationDevice", "No Examination possible - Device")

; === FAVORITTER SECTION ===
myGui.SetFont("s16")
myGui.Add("Text", , "Favoritter")
myGui.SetFont("s10")
btnFavNormal := myGui.Add("Button", , "Normal Device")
btnFavNormal.OnEvent("Click", selectFavorite)

; === LAUNCH BUTTON ===
myGui.SetFont("s12 bold")
myGui.Add("Button", "w150", "Complete case").OnEvent("Click", launchHandler)

; === INVESTIGATION DATE ===
btnStartDate := myGui.Add("Button", "w100", "Start date")
btnStartDate.OnEvent("Click", StartDateHandler)

StartDateHandler(*) {
WinActivate("ahk_exe msedge.exe")
WinWaitActive("ahk_exe msedge.exe")
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigation date - udfyld.png", 120, 5, 30, 100, 50) {
        MsgBox("not found")
        return
    }
    Click(3)
    SendText(investigationdate)
    Sleep 100
    MouseGetPos(&x, &y)
    MouseMove(x + 0, y + -56)
    Click
    Sleep 500
    



}
; === Cracked long texts ===
myGui.SetFont("s10 norm", "Segoe UI")  ; s10 = size 10, norm = not bold
myGui.Add("Text", , "Crack long setups")

; Filling department
btnFillingdept := myGui.Add("Button", "w180", "Filling Department")
btnFillingdept.OnEvent("Click", StartFillingdept)
StartFillingdept(*) {
    A_Clipboard := FillingDepartmentInfo()
}
FillingDepartmentInfo() {
    return "Please determine whether the observed cracks originate from the filling process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* DV review with focus on cracks`n* Visual inspection of all relevant reserve/retain samples of the involved batch available at your site for cracks.`n `nAccording to the investigation result, either assign:`n* The result code “Glass : Cracks - Filling” if the fault observed is due to the filling process`n* -or- the result code “General : Forwarded for further Investigation and Conclusion” if the fault observed is NOT due to the filling process."
}


; Assembly Department


btnAssemblydept := myGui.Add("Button", "w180", "Assembly Department")
btnAssemblydept.OnEvent("Click", StartAssemblydept)

StartAssemblydept(*) {
    A_Clipboard := AssemblyDepartmentInfo()
}

AssemblyDepartmentInfo() {
    return "Please determine whether the observed cracks originate from the assembly process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* DV review with focus on cracks`n* Visual inspection of at least one reserve/retain sample of the involved batch at your site for cracks.`n`nAccording to the investigation result, either assign:`n* The result code “Glass : Cracks - Assembly” if the fault observed is due to the assembly process`n* -or- the result code “General : Forwarded for further Investigation and Conclusion” if the fault observed is NOT due to the assembly process."
}

; Packaging Department
btnPackagingdept := myGui.Add("Button", "w180", "Packaging Department")
btnPackagingdept.OnEvent("Click", StartPackagingdept)

StartPackagingdept(*) {
    A_Clipboard := PackagingDepartmentInfo()
}

PackagingDepartmentInfo() {
    return "Please determine whether the observed cracks originate from the packaging process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* DV review with focus on cracks`n* Visual inspection of all reserve/retain samples of the involved batch at your site for cracks, if available.`n`nThe filling and assembly departments have investigated the complaint sample(s) and rejected the fault to be due to their processes. Therefore, according to the investigation result in the packaging department, either:`n* Tick “New fault investigation” along with a short description if the fault observed is due to the packaging process`n* -or- assign a result code describing a handling fault."
}

; Assembly / Packaging Department
btnAssemblyPackaging := myGui.Add("Button", "w180", "Assembly/Packaging")
btnAssemblyPackaging.OnEvent("Click", StartAssemblyPackaging)

StartAssemblyPackaging(*) {
    A_Clipboard := AssemblyPackagingDepartmentInfo()
}

AssemblyPackagingDepartmentInfo() {
    return "Determine whether the observed cracks originate from the assembly or packaging process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* NC review with focus on cracks`n* Visual inspection of a few reserved samples of the involved batches at your site for cracks.`n`nThe filling department has investigated the complaint sample(s) and rejected the fault to be due to their process. Therefore, according to the investigation result in the assembly and packaging departments, either assign:`n* The result code “Glass : Cracks - Assembly” if the fault observed is due to the assembly process`n* Tick “New fault investigation” along with a short description if the fault observed is due to the packaging process`n* -or- a result code describing a handling fault."
}

; Filling / Assembly / Packaging Department
btnFillingAssemblyPackaging := myGui.Add("Button", "w180", "Filling/Assembly/Packaging")
btnFillingAssemblyPackaging.OnEvent("Click", StartFillingAssemblyPackaging)

StartFillingAssemblyPackaging(*) {
    A_Clipboard := FillingAssemblyPackagingDepartmentInfo()
}

FillingAssemblyPackagingDepartmentInfo() {
    return "Please determine whether the observed cracks originate from the filling, assembly or packaging process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* DV review with focus on cracks`n* Visual inspection of all reserve/retain samples of the involved batches at your site for cracks.`n`nAccording to the investigation result, either assign:`n* The result code “Glass : Cracks - Filling” if the fault observed is due to the filling process`n* The result code “Glass : Cracks - Assembly” if the fault observed is due to the assembly process`n* Tick “New fault investigation” along with a short description if the fault observed is due to the packaging process`n* -or- a result code describing a handling fault."
}




; === FAVORIT FUNKTION ===
selectFavorite(*) {
    global chkVisualFunc, chkUsedUp, chkDrug
    chkVisualFunc.Value := true
    chkUsedUp.Value := true
    chkDrug.Value := true
}




ResumeTimer() {
    global timerRunning
    timerRunning := true
}





launchHandler(*) {

    global myGui, timerRunning
    global chkVisual, chkVisualFunc, vchkNeedleFlow, chkUsedUp, chkDevNorm, chkDevNormGap, chkDevNormAir, chkNoLeakage, chkEmptyPartly, chkPhotoVideo, 
    chkDrug, chkDevice, chkAir, chkBulging, chkNoSampleDrug, chkNoSampleDevice, chkNoAdditionalDrug, chkNoAdditionalDevice, chkWasherGap, chkNoExaminationDrug, chkNoExaminationDevice

    myGui.Hide()
    SetTimer(ResumeTimer, -60000)  ; Resume after 60 seconds
    ; --- VISUAL ---
    ; --- VISUAL ---
    ;sleep 2000
    WinActivate("ahk_exe msedge.exe")
    ;Click
    ;sleep 2000
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\tom start date.png", 120, 5, 23, 1, 1) {
    søgognaviger("hy se")
    søgognaviger("ty res")
    }
    if searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\tom start date.png", 120, 5, 23, 5, 50) {
        Click(3)
        SendText(investigationdate)
        Sleep 100
        MouseGetPos(&x, &y)
        MouseMove(x + 0, y + -56)
        Click
        sleep 1000
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations conducted.png", 120, 5, 23, 100, 50) {
            MsgBox "Investigations conducted not found"
        }
    }

    if chkVisual.Visible && chkVisual.Value {
        WinActivate("ahk_exe msedge.exe")
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations conducted.png", 120, -22, 33, 1, 1)
        {
        søgognaviger("al inv")
        søgognaviger("ty res")
        }
        
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations conducted.png", 120, -22, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }


    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
    Sleep 200
        
        SendText("vis")
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\general _ Visual, valg.png", 10, 52, 3, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found dsad "
            return  ; Stop scriptet her
        }
        Send("{Enter}")
        
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\general _ Visual, valgt.png", 10, 52, 3, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found dsad "
            return  ; Stop scriptet her
        }
    }
    ; --- VISUAL AND FUNCTIONAL---
        
    if chkVisualFunc.Visible && chkVisualFunc.Value {
        WinActivate("ahk_exe msedge.exe")
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations conducted.png", 60, -22, 33, 1, 1)
        {
        søgognaviger("al inv")
        søgognaviger("ty res")
        }
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations conducted.png", 60, -22, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
    Sleep 300
    SendText("d f")
    Sleep 800
    Send("{Enter}")
    Sleep 400
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\general _ Visual and functional.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
    }

    ; --- NEEDLE - FLOW ---
    if chkNeedleFlow.Visible && chkNeedleFlow.Value {
        WinActivate("ahk_exe msedge.exe")
        søgognaviger("al inv")
        søgognaviger("ty res")
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Investigations conducted.png", 60, -22, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
    Sleep 300
    send "c : n"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\søg ccc Needleflow.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        send "{Enter}"
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\ccc Needleflow.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        }

    ; Efter Visual
    søgognaviger("nt descr")
    søgognaviger("ty res")
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\inv. activity lookup.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
    Click
    sleep 500

    ; --- LOOKUP TEXT ---
    ; --- FT : Used up ---
    if chkUsedUp.Visible && chkUsedUp.Value {
        SendText("ft : u")
            if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\ft _ used up - søg.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        Send("{Enter}")
            if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\ft _ used up.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
    }
    ; === DEVICE : NORMAL ===
    if chkDevNorm.Visible && chkDevNorm.Value {
        SendText("device : norm")
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\device _ normal - søg.png", 60, 2, 0, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        Click
                if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\device _ normal.png", 60, 2, 0, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
    }
    ; === DEVICE : NORMAL GAP ===
    if chkDevNormGap.Visible && chkDevNormGap.Value {
        SendText("gap")
        sleep 500
        Send("{Enter}")
        Sleep 300
            if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\pref _ device _ normal _ gap.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        
    }


    ; === DEVICE : NORMAL AIR ===
    if chkDevNormAir.Visible && chkDevNormAir.Value {
    send "l : a"
            if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\pref _ device _ normal _ air - søg.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }
    send "{Enter}"
            if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\pref _ device _ normal _ air.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }    
    }


    ; === NO LEAKAGE ===


    if chkNoLeakage.Visible && chkNoLeakage.Value {
        send "leak"
            if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\No sign of leakage søg.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }


        Click
            if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\No sign of leakage.png", 60, 2, 2, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
    }

    if chkEmptyPartly.Visible && chkEmptyPartly.Value {
        send "y/"
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\empty partly empty søg.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }
        send "{Enter}"
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\empty partly empty.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }
    }


    if chkPhotoVideo.Visible && chkPhotoVideo.Value {
        send "pho"
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\photo video søg.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }
        send "{Enter}"
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\photo video.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }


    }     
    ; Efter Lookup Text
    Send("{Tab 6}")
    Sleep 300

    ; --- RESULT CODE ---
    ; --- Normal Drug ---

    if chkDrug.Visible && chkDrug.Value {
    send "^f"
    Sleep 200
    send "Corrective Actions"
    sleep "200"
    send "{Escape}"
    Sleep 200
         if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    }
    Click
    sleep 100



if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 200
    send "norm"
    Sleep 1500
    send "{Enter}"
    sleep 2500

    ; === NORMAL DEVICE
    }
    if chkDevice.Visible && chkDevice.Value {
    søgognaviger("tive actio")
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 70, 52, 30, 1, 1)
    {
       if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 70, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 70, 52, 30, 10, 50)
    {
        MsgBox "not foundgfdgd"
        return
    }

    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her

    click
    sleep 200
    send "ct - dev"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\søg Normal product - device.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
    sleep 200

    
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Normal product - device.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Tab}"
    }

         ; === Air ===
             if chkAir.Visible && chkAir.Value {
    søgognaviger("Corrective Actions")

if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "air"

    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\air - søg.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    send "{Enter}"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\air.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Tab}"
    søgognaviger("air - hand")
    søgognaviger("add rec")

    sleep 1000
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\air - edit.png", 100, -5, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    Send "{Down 9}"
    Sleep 150
    Send "+{Down 12}"
    Sleep 150
    send "{BackSpace}"
    }




         ; === Bulging Rubber membrane ===


    if chkBulging.Visible && chkBulging.Value {
    søgognaviger("Corrective Actions")
    send "^f"
    Sleep 200
    send "Corrective Actions"
    sleep "200"
    send "{Escape}"
    Sleep 100

 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
        send "bul"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Bulging rubber membrane - søg.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    send "{Enter}"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Bulging rubber membrane.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Tab}"
    søgognaviger("ng - hand")
    søgognaviger("add rec")

    sleep 1000
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Bulging rubber membrane - edit.png", 100, -5, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    Send "+{Down 2}"
    Sleep 150
    send "{BackSpace}"
    Sleep 150
    Send "{Down 2}"
    Sleep 150
    Send "+{Down}"
    Sleep 150
    send "{BackSpace}"
    Sleep 150
    Send "{Down 6}"
    Sleep 150
    Send "+{Down 7}"
    Sleep 150
    send "{BackSpace 2}"
    }

        ; === No Sample - Drug ===
    if chkNoSampleDrug.Visible && chkNoSampleDrug.Value {
    søgognaviger("Corrective Actions")
    
 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "sa"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\søg no sample available drug.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no sample avaiable drug.png", 40, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    }

        ; === No Sample - Drug ===
    if chkNoSampleDevice.Visible && chkNoSampleDevice.Value {
    søgognaviger("Corrective Actions")

 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "sa"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no sample avaiable device søg.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no sample avaiable device.png", 40, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    }

        ; === No Additional - Drug ===

    if chkNoAdditionalDrug.Visible && chkNoAdditionalDrug.Value {
    send "^f"
    Sleep 200
    send "Corrective Actions"
    sleep "200"
    send "{Escape}"
    Sleep 100

 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "ad"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no additional - drug søg.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no additional - drug.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    }

        ; === No Additional - Drug ===
    if chkNoAdditionalDevice.Visible && chkNoAdditionalDevice.Value {
    send "^f"
    Sleep 200
    send "Corrective Actions"
    sleep "200"
    send "{Escape}"
    Sleep 100

 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "ad"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no additional - device søg.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no additional - device.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    }


        ; === Washer / Gap ===
    if chkWasherGap.Visible && chkWasherGap.Value {
    send "^f"
    Sleep 200
    send "Corrective Actions"
    sleep "200"
    send "{Escape}"
    Sleep 100

 if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "gap"
    
    
if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Gap - søg.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\Gap.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    }

    if chkNoExaminationDevice.Visible && chkNoExaminationDevice.Value {
    send "^f"
    Sleep 200
    send "Corrective Actions"
    sleep "200"
    send "{Escape}"
    Sleep 200

if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 70, 52, 30, 5, 50)
    {
       if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\add record - result code2.png", 70, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\udfyld resultcode.png", 70, 52, 30, 100, 50)
    {
        MsgBox "not foundgfdgd1"
        return
    }

    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her

    click
    sleep 200
    send "no ex"
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no examination possible - device søg.png", 70, 0, 0, 100, 50)
    {
        MsgBox "not foundgfdgd2"
        return
    }
    Click
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no examination possible - device.png", 70, 0, 0, 100, 50)
    {
        MsgBox "not foundgfdgd3"
        return
    }  
    }




    ; Efter Result Code
    sleep 200
    søgognaviger("naliza")
    

    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\additional corrective.png", 90, 52, 40, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }


    ; Checker om CAPA IKKE er udfyld
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no capa udfyldt.png", 90, 52, 40, 1, 1)
        {
        ; Hvis CAPA IKKE er udfyldt, udfyldes det
        Click
        Sleep 200
        send "n"
        if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no capa udfyld.png", 90, 52, 40, 100, 50)
            {
                MsgBox "not found"
                return
            }
            send "{Enter}"
    
        ; Checker igen om CAPA IKKE er udfyld
    if !searchImage2("C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\VS code\screenshots\no capa udfyldt.png", 10, 52, 40, 100, 50)
        {
            MsgBox "not found"
            return 
        }
        send "{Tab 2}"
        }
    send "{Tab 1}"
}




!Backspace::
{
    chkVisual.Value := false
    chkNoSampleDrug.Value := false
    chkPhotoVideo.Value := false
    chkNoSampleDevice.Value := false
    chkVisualFunc.Value := false
    chkNeedleFlow.Value := false
    chkUsedUp.Value := false
    chkDevNorm.Value := false
    chkDevNormGap.Value := false
    chkNoLeakage.Value := false
    chkBulging.Value := false
    chkDrug.Value := false
    chkDevice.Value := false
    chkNoSampleDrug.Value := false
    chkNoAdditionalDrug.Value := false
    chkNoAdditionalDevice.Value := false
    chkWasherGap.Value := false
    chkNoExaminationDrug.Value := false
    chkNoExaminationDevice.Value := false
}


!Enter::
{

    WinActivate ("NovoBot Ultra Max Pro 11 ahk_class AutoHotkeyGUI")
    if WinActive("NovoBot Ultra Max Pro 11 ahk_class AutoHotkeyGUI")
    {
        launchHandler()
        WinActivate("ahk_exe msedge.exe")
    }
}

!æ::
{chkNoSampleDevice.Value := true
chkPhotoVideo.Value := true
}

!l::
{chkNoSampleDrug.Value := true
chkPhotoVideo.Value := true
}

!+æ::
{chkDevice.Value := true
}
!+l::
{chkDrug.Value := true
}


;#endregion
