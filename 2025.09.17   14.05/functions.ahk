; Den nye hvor gui ikke virker

global allimagepath := "H:\screenshots\reference pictures\"
;global allimagepath := "C:\Users\MXPB\OneDrive - Novo Nordisk\Desktop\AHK til eksport\reference pictures\"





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


Activate_GloW() {
    mygui.Hide()
    WinActive("ahk_exe msedge.exe")

    if searchImage2(allimagepath "er ctrl f aktivt.png", 10, 10, 10, 1, 1, true)
    {
        Click
        ;MouseMove(-500, 600)
    }
    if WinActive("ahk_exe msedge.exe") {
        if !searchImage2(allimagepath "check at glow er åbent.png", 90, 52, 3, 1, 1) {
            MsgBox "GloW not active"
            return false  ; Returner false hvilev fundet
        }
        return true  ; Returner true hvis billedet blev fundet
    }
    return false  ; Returner false hvis Edge ikke er aktiv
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


BatchDrilldown()
{
if !Activate_GloW() {
    return
}
;Try to find the Lookup Product Hierarchy image first
if !searchImage2(allimagepath "Lookup product heiracrhy.png", 60, -5, 14, 1, 1)
    {
        ;If Lookup Product Hierarchy cannot be found, click "Prepare product heirarchy"
        if !searchImage2(allimagepath "prepare product heirarchy.png", 125, 15, 4, 100, 50, true)
        {
            MsgBox "Prepare product heirarchy not found"
            return
        }
        sleep 100
        Click
        Sleep 500

    }
; If "prepare product heirarchy" has allready been clicked, click "Lookup product heiracrhy"
if !searchImage2(allimagepath "Lookup product heiracrhy.png", 85, -5, 14, 100, 50, true)
    {
        MsgBox "Lookup product heiracrhy not found"
        return
    }
    Sleep 100
    Click

    if !searchImage2(allimagepath "Lookup product heiracrhy - loaded.png", 70, 5, 5, 40, 100, true)
    {
        MsgBox "not found2"
        return
    }
    Click
    Loop 20
    {
        if searchImage2(allimagepath "uni-nr.png", 140, 5, -20, 1, 1, true)
        {
            Click
            Sleep 50

            if searchImage2(allimagepath "Lookup product heiracrhy - OK button.png", 130, 5, 20, 1, 1, true)
            {
                Click
                Sleep 50
            }

            if searchImage2(allimagepath "drilldown loaded.png", 130, 5, 20, 100, 100, true)
            {
                Sleep 500
                Click
                Sleep 800

                ; Tjek for duplicate levels
                if searchImage2(allimagepath "batch heiracrhy - duplicate levels check.png", 130, 5, 20, 10, 10, false)
                {
                    MsgBox "duplicate drilldown"
                }
                else
                {
                    
                    Send "^+s"
                    Sleep 1000
                    if !searchImage2(allimagepath "drilldown loaded.png", 50, 5, 20, 100, 10, false)
                {
                    MsgBox "sagen er gemt efter drilldown not found"
                }
                    Sleep 200
                        søgognaviger("al inv")
                    if !searchImage2(allimagepath "visual investigation.png", 130, 5, 85, 20, 10, true)
                    {
                    MsgBox "visual investigation not found"
                }
                Click
                }
                break
            }
        }
        else if searchImage2(allimagepath "drilldown pil.png", 20, 5, 3, 1, 1, true)
        {
            Click
            Sleep 10
        }
        
        else if searchImage2(allimagepath "drilldown pil er ikke i bund.png", 20, 5, 20, 1, 1, true)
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
    mygui.Show("x1330 y0") 
}


UdfyldManufacturingSite()
{

    
søgognaviger("created by")
søgognaviger("d pro")
    A_Clipboard := ""
       ; Hvis Koriyama er man. site
    if searchImage2(allimagepath "er koriyama udfyldt.png", 20, 0, 0, 1, 1, false)
    {send "^3"
    return
    }

    ; Hvis et batch er flagged og WARNING er noteret;
    if searchImage2(allimagepath "warning - flagged batch.png", 30, 0, 0, 1, 1, false)
    {MsgBox "Flagged Batch"
    return
    }
    


    ; Kigger efter expiration date
    if !searchImage2(allimagepath "expiration date.png", 38, 30, 17, 10, 50, true)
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

        if !searchImage2(allimagepath "batch number value.png", 40, 10, 17, 10, 50, true)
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
            if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50, true)
                {
                    MsgBox "Responsible manufacturing site not found"
                    return
                }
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
        if !searchImage2(allimagepath "batch number value.png", 40, -40, 17, 10, 50, true)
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
                if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50, true)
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
                if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50, true)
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
                if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50, true)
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
                if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50, true)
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
                if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50, true)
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
                if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50, true)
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
                if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50, true)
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
                if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50, true)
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
                if !searchImage2(allimagepath "Responsible man site.png", 40, 30, 37, 10, 50)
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

ComplaintCodesChecker()
{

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
    ClipSaved := ClipboardAll()       ; Gem nuværende clipboard
    A_Clipboard := ""                 ; Ryd clipboard
    Send("^a")                        ; Marker alt
    Sleep 50
    Send("^c")                        ; Kopiér
    Sleep 100
    Click                             ; Fjern markering
    Sleep 350

    if !ClipWait(1)                   ; Vent op til 1 sekund på clipboard
    {
        MsgBox("Complaint description not checked. Please try again.")
        A_Clipboard := ClipSaved
        return
    }
    clipboardContent := Trim(A_Clipboard)  ; Fjern mellemrum og linjeskift

    if (clipboardContent = "")
    {
        MsgBox("clipboard not loaded")
        A_Clipboard := ClipSaved
        return
    }

    clipboardContent := StrLower(clipboardContent)
    words := ["age", "weight", "address", "height", "kilo", "kg", "years", "old", ".png", "jpeg", ".jpg", "jfif", "mp4", "png", "bacteria", "mix-up", "mixed up", "Dear", "Health Authority name"]
    foundWords := []

    for index, word in words
    {
        if (InStr(clipboardContent, word))
        {
            foundWords.Push(word)
        }
    }

    if (foundWords.Length > 0)
    {
        foundWordsList := ""
        for index, word in foundWords
        {
            foundWordsList .= word . "`n"
        }
        MsgBox("Check the following words for Personal Information:`n" foundWordsList)
    }
    else
    {
        MsgBox("Personal information : CLEAR")
    }

    A_Clipboard := ClipSaved
    ClipSaved := ""
    return
}


BatchnumberChecker()
{
    if WinActive("ahk_exe msedge.exe") {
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
}

NNInvestigator()
{

    
    søgognaviger("ted by")
    sleep 200
    send "+!c"
    Sleep "2500"
    if searchImage2(allimagepath "NN investigator.png", 30, 0, 0, 100, 10)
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

    if !searchImage2(allimagepath "assigned investigator is CCC.png", 70, 0, 0, 1, 1)
        {
        søgognaviger("ted by")
        }
    Sleep 100
    ;check assigned investigator is CCC
    if !searchImage2(allimagepath "assigned investigator is CCC.png", 70, 0, 0, 100, 50)
        {
            MsgBox "CCC investgator not assigned"
            return
        }
        ToolTip "sit"
        Sleep 100
    if !searchImage2(allimagepath "click invesigation site box.png", 70, 0, 29, 100, 50)
        {
            MsgBox "CCC investgator not assigned"
            return
        }
        Sleep 100
    
    Click 3
    Sleep 100
    loop 4 {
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
    if searchImage2(allimagepath "number of samples to investigate.png", 20, 52, 3, 3, 3)
        {
            MsgBox "Samples not filled"
            return
        }
    send "+!i"
    sleep 40
    if !searchImage2(allimagepath "phase dialog - investigation phase.png", 20, 52, 3, 120, 50)
    {
        MsgBox "not found"
        return
    }

    send "{Enter}"
    sleep 40

    if !searchImage2(allimagepath "reopen ccc investigation.png", 60, 52, 3, 120, 50)
    {
        MsgBox "not found"
        return
    }
    Click
    if !searchImage2(allimagepath "er jeg i en ny investigation.png", 20, 52, 3, 120, 50)
    {
        MsgBox "not found"
        return
    }
    send "^+b"
    if !searchImage2(allimagepath "er jeg i en ny BTR.png", 100, 52, 3, 120, 50)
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
    
        if !searchImage2(allimagepath "er jeg i en ny investigation.png", 20, 52, 3, 120, 50)
        {
            MsgBox "not found batch"
            return
        }
        søgognaviger("ccc inv")
        søgognaviger("initi")
        if !searchImage2(allimagepath "Batch trend OK.png", 20, 1, 50, 120, 50)
        {
            MsgBox "not found"
            return
        }
        Click
        sleep 400
        if !searchImage2(allimagepath "Batch trend OK - ticked.png", 130, 1, 50, 120, 50)
        {
            MsgBox "Batch trend OK - ticked.png not found"
            return
        }
        Sleep 10
        loop 20 { 
            tap10sec
        }
        tap10sec
        Sleep 1800
        Click
        søgognaviger("ty res")
        if !searchImage2(allimagepath "Investigations conducted.png", 120, -52, 40, 100, 50)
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
    

    ToolTip key1 " Samples used. Enter amount of samples to investigate (0-9)"
    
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
        if !Activate_GloW() {
        return
    }
        
        ; Kald funktionen med den indfangede tast og tilføj preLoopCount
        sampleAmountforskel2(key1, newInput, space)
        mygui.Show("x1330 y0")  
    } else {
        ToolTip "Ingen knap valgt" 
        Sleep 1000
        ToolTip()  ; Fjern tooltip
    }
    return
}




create_investigation() {
    if !Activate_GloW() {
    return
    }
    if !searchImage2(allimagepath "Create Investigation.png", 70, 52, 3, 1, 1) {
        søgognaviger("hi")
        søgognaviger("cc c")
    }

    if !searchImage2(allimagepath "Create Investigation.png", 70, 52, 3, 100, 50, true) {
        MsgBox "not found"
        return
    }
    Click
    mygui.Show("x1330 y0")
    return
}


VurderSummary()
{
if !searchImage2(allimagepath "er jeg i case summary.png", 70, 52, 3, 120, 50, true)
    {
        MsgBox "ikke i summary site"
        return  ; Stop scriptet her
    }
if searchImage2(allimagepath "vurder summary.png", 10, 52, 3, 6, 5, false)
    {

        if !searchImage2(allimagepath "normal case summary checkbox.png", 70, 0, 0, 1, 1, true)
            {
                MsgBox "not Found"
            return  ; Stop scriptet her
            }
        Click
    }
    else
    {
if searchImage2(allimagepath "extended case summary checkbox.png", 70, 0, 0, 6, 50, true)
    {
        Click
    }
    }
}



^5::
{
VurderSummary2
}


VurderSummary2()
{
    
    if !searchImage2(allimagepath "naviger til casesummary indhold.png", 100, 0, 40, 100, 50)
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

    if !searchImage2(allimagepath "naviger til casesummary modtagerfelt.png", 100, 0, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
; Hvis QP_TIAN er modtager:
    if RegExMatch(A_Clipboard, "202\d{3,6}[A-Za-z0-9]*")
    {
        if !searchImage2(allimagepath "qp_tian - assigned.png", 100, 0, 0, 1, 1)
        {
    sleep 200
    send "qp_tian"
    sleep 200
    if !searchImage2(allimagepath "qp_tian.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    sleep 200
    send "{Enter}"

        }
}

; Hvis Clayton er modtager
if RegExMatch(A_Clipboard, "\wZF\w{4}")
{
           if !searchImage2(allimagepath "qp clay - assigned.png", 100, 0, 0, 1, 1)
        {
        sleep 200
    send "qp clay"
    sleep 200
    if !searchImage2(allimagepath "qp clay.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    sleep 200
    send "{Enter}"
}
}


; Hvis Værløse er modtager
if RegExMatch(A_Clipboard, "\wC7\w{4}")
{
               if !searchImage2(allimagepath "qp biopharm norditropin - assigned.png", 100, 0, 0, 1, 1)
        {
    sleep 200
    send "rm no"
    sleep 200
    if !searchImage2(allimagepath "qp biopharm norditropin.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    sleep 200
    send "{Enter}"
}
}
; Hvis Hillerød er modtager (QP DFP)
if RegExMatch(A_Clipboard, "\wP5\w{4}")
{
               if !searchImage2(allimagepath "qp biopharm norditropin - assigned.png", 100, 0, 0, 1, 1)
        {
        sleep 200
    send "ite de"
    sleep 50
    if !searchImage2(allimagepath "qp dfp site denmark.png", 100, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    Sleep 200
    send "{Enter}"
}
}

; Hvis Chartres er modtager
if RegExMatch(A_Clipboard, "\w(H7|T6|A7|FG)\w{4}")
{
    if !searchImage2(allimagepath "qp chartres - assigned.png", 100, 0, 0, 1, 1)
        {
    sleep 200
    send "qp chart"
    sleep 200
    if !searchImage2(allimagepath "qp chartres.png", 100, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    sleep 200
    send "{Enter}"
}
}

; Hvis PCI Rockford er 
if RegExMatch(A_Clipboard, "\wAR\w{4}")
{
        if !searchImage2(allimagepath "qp novonorm - assigned.png", 100, 0, 0, 1, 1)
        {
    sleep 200
    send "qp novo"
    sleep 200
    if !searchImage2(allimagepath "qp novonorm.png", 100, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    sleep 200
    send "{Enter}"
}
}

; Hvis QP needles  
if RegExMatch(A_Clipboard, "(\w(E6|S7)\w{4})|(?i:NovoFine)")
{
            if !searchImage2(allimagepath "qp needles - assigned.png", 100, 0, 0, 1, 1)
        {
    Sleep 200
    Send "qp nee"
    Sleep 200
    if !searchImage2(allimagepath "qp needles.png", 100, 0, 0, 100, 50)
    {
        MsgBox "not found"
        return
    }
    Sleep 200
    Send "{Enter}"
}
}

loop 5
if searchImage2(allimagepath "slet inv numre i summary.png", 100, 10, 0, 1, 5)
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
    if searchImage2(allimagepath "approval red box checker.png", 20, 52, 3, 30, 50)
    {
        MsgBox "Evaluate eller flere investigations"
        return  ; Stop scriptet her
    }
    if !searchImage2(allimagepath "reopen case after approval.png", 10, 22, 0, 100, 50)
    {
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    if !searchImage2(allimagepath "genåben sag.png", 10, 52, 3, 100, 50)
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
    VerifyCommon(allimagepath "åben subform 1.png",
                 allimagepath "Investigations Verified 2.png",
                 allimagepath "åben subform 1.png")
}
Verify2()
{
    VerifyCommon(allimagepath "åben subform 2.png",
                 allimagepath "Investigations Verified 2.png",
                 allimagepath "åben subform 2.png")
                 Verify1
}
Verify3()
{
    VerifyCommon(allimagepath "åben subform 3.png",
                 allimagepath "Investigations Verified 2.png",
                 allimagepath "åben subform 3.png")
                 Verify2
}
Verify4()
{
    VerifyCommon(allimagepath "åben subform 4.png",
                 allimagepath "Investigations Verified 2.png",
                 allimagepath "åben subform 4.png")
                 Verify3
}
Verify5()
{
    VerifyCommon(allimagepath "åben subform 5.png",
                 allimagepath "Investigations Verified 2.png",
                 allimagepath "åben subform 5.png")
                 Verify4

}
verifyy()
{

if !searchImage2(allimagepath "sikre at jeg er i product tab.png", 80, 0, 20, 120, 50)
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





OpenNewCaseFromExcel()
{

    sleep 250
    WinActivate("ahk_class XLMAIN")
    sleep 250    
    send "{LAlt}"
    sleep 350
    send "{h}"
    sleep 350
    send "{h}"
    if !searchImage2(allimagepath "red filler.png", 100, 0, 0, 100, 50)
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


if !searchImage2(allimagepath "indtast nyt casenummer i glow.png", 10, 50, 0, 100, 50)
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



if !searchImage2(allimagepath "åben ny sag.png", 10, 22, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click


 if !searchImage2(allimagepath "genåben sag.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    ; Hvis billedet Ikke BLEV fundet, fortsæt her

    Send "+!p"
;
 if !searchImage2(allimagepath "åben product tap.png", 20, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
        
return
}





