#Requires AutoHotkey v2.0
#Include %A_ScriptDir%\functions.ahk

; Opret start gui

startgui := Gui("+AlwaysOnTop +Resize", "startgui")

; Opret GUI
myGui := Gui("+AlwaysOnTop +Resize", "NovoBot Ultra Max Pro 11")
myGui.SetFont("s10")
myGui.Add("Text", "200", "")  ; Udvider GUI'en
; Tilføj en TabControl med 4 tabs
tabs := myGui.Add("Tab3", "w300 h1500", ["CC investigation", "Cracked long setups", "Instructions", "Hotstrings"])

; --- Indhold for Tab 1 ---
tabs.UseTab(1)

myGui.Add("Text",, "")

; === Investigations Conducted ===
myGui.SetFont("s16")
myGui.Add("Text", , "Investigations Conducted")
myGui.SetFont("s10")
chkVisual := myGui.Add("CheckBox", "vchkVisual", "Visual")
chkVisualFunc := myGui.Add("CheckBox", "vchkVisualFunc", "Visual and functional")
chkNeedleFlow := myGui.Add("CheckBox", "vchkNeedleFlow", "Needle - Flow")


; === Inv. Activity Lookup ===
myGui.SetFont("s16")
myGui.Add("Text", , "Investigations Conducted")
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
myGui.Add("Text", , "Result Codes")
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



; === LAUNCH BUTTON ===
myGui.SetFont("s12 bold")
myGui.Add("Button", "w150", "Fill in codes").OnEvent("Click", launchHandler)
; ; === INVESTIGATION DATE ===
; btnStartDate := myGui.Add("Button", "w100", "Start date")
; btnStartDate.OnEvent("Click", StartDateHandler)

; StartDateHandler(*) {
;     WinActivate("ahk_exe msedge.exe")
;     Click
;     sleep 200
;     if !searchImage2(allimagepath "tom start date.png", 120, 5, 23, 1, 1) {
;             søgognaviger("hy se")
;             søgognaviger("ty res")
;         }
;     if searchImage2(allimagepath "tom start date.png", 120, 5, 23, 5, 50) {
;             Click(3)
;             SendText(investigationdate)
;             Sleep 100
;             MouseGetPos(&x, &y)
;             MouseMove(x + 0, y + -56)
;             Click
;             sleep 1000
;         }
; }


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


Navigate_to_Investigations_Conducted()
{        
if !searchImage2(allimagepath "Investigations conducted.png", 120, -22, 33, 1, 1)
    {
        søgognaviger("al inv")
        søgognaviger("ty res")
    }
if !searchImage2(allimagepath "Investigations conducted.png", 120, -22, 33, 100, 50)
    {
        MsgBox "not found"
        return
    }
Click
}


CheckMultipleInvestigationsConducted()
{
WinActivate("ahk_exe msedge.exe")
global investigations_conducted  ; Gør variablen global inden i hotkeyen
if !investigations_conducted
    {
        global investigations_conducted := true  ; Sæt til true
        Navigate_to_Investigations_Conducted()
    }
else
    {
        Sleep 1000
    }
}

Navigate_to_InvActivityLookup()
{        
if !searchImage2(allimagepath "inv. activity lookup.png", 120, -22, 33, 1, 1)
    {
        søgognaviger("al inv")
        søgognaviger("ty res")
    }
if !searchImage2(allimagepath "inv. activity lookup.png", 120, -22, 33, 100, 50)
    {
        MsgBox "not found"
        return
    }
Click
}
CheckMultipleInvActivityLookup()
{
global InvActivityLookup  ; Gør variablen global inden i hotkeyen
if !InvActivityLookup
    {
        global InvActivityLookup := true  ; Sæt til true
        Navigate_to_InvActivityLookup()
    }
else
    {
        Sleep 1000
    }
}



launchHandler(*) {

    global myGui, timerRunning
    global chkVisual, chkVisualFunc, vchkNeedleFlow, chkUsedUp, chkDevNorm, chkDevNormGap, chkDevNormAir, chkNoLeakage, chkEmptyPartly, chkPhotoVideo, 
    chkDrug, chkDevice, chkAir, chkBulging, chkNoSampleDrug, chkNoSampleDevice, chkNoAdditionalDrug, chkNoAdditionalDevice, chkWasherGap, chkNoExaminationDrug, chkNoExaminationDevice


    ; --- Launch handler start ---
    myGui.Hide()
    SetTimer(ResumeTimer, -60000)  ; Resume after 60 seconds

    global investigations_conducted := false
    WinActivate("ahk_exe msedge.exe")


    Click
    sleep 200
    if !searchImage2(allimagepath "tom start date.png", 120, 5, 23, 1, 1) {
            søgognaviger("hy se")
            søgognaviger("ty res")
        }
    if searchImage2(allimagepath "tom start date.png", 120, 5, 23, 5, 50) {
            Click(3)
            SendText(investigationdate)
            Sleep 100
            MouseGetPos(&x, &y)
            MouseMove(x + 0, y + -56)
            Click
            sleep 1000
        }

    ; --- VISUAL ---
    if chkVisual.Visible && chkVisual.Value {
    WinActivate("ahk_exe msedge.exe")
    CheckMultipleInvestigationsConducted()
    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
    Sleep 200
        
        SendText("vis")
        if !searchImage2(allimagepath "general _ Visual, valg.png", 10, 52, 3, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found dsad "
            return  ; Stop scriptet her
        }
        Send("{Enter}")
        
        if !searchImage2(allimagepath "general _ Visual, valgt.png", 10, 52, 3, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found dsad "
            return  ; Stop scriptet her
        }
    }
    ; --- VISUAL AND FUNCTIONAL---
    if chkVisualFunc.Visible && chkVisualFunc.Value {
        WinActivate("ahk_exe msedge.exe")
        CheckMultipleInvestigationsConducted()
        WinActivate("ahk_exe msedge.exe")
        Sleep 300
        SendText("d f")
        Sleep 800
        Send("{Enter}")
        Sleep 400
        if !searchImage2(allimagepath "general _ Visual and functional.png", 60, 2, 33, 100, 50)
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
        if !searchImage2(allimagepath "Investigations conducted.png", 60, -22, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
    Sleep 300
    send "c : n"
    if !searchImage2(allimagepath "søg ccc Needleflow.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        send "{Enter}"
        if !searchImage2(allimagepath "ccc Needleflow.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        }

    ; Efter Visual
    søgognaviger("nt descr")
    søgognaviger("ty res")
    if !searchImage2(allimagepath "inv. activity lookup.png", 60, 2, 33, 100, 50)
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
            if !searchImage2(allimagepath "ft _ used up - søg.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        Send("{Enter}")
            if !searchImage2(allimagepath "ft _ used up.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
    }
    ; === DEVICE : NORMAL ===
    if chkDevNorm.Visible && chkDevNorm.Value {
        SendText("device : norm")
        if !searchImage2(allimagepath "device _ normal - søg.png", 60, 2, 0, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        Click
                if !searchImage2(allimagepath "device _ normal.png", 60, 2, 0, 100, 50)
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
            if !searchImage2(allimagepath "pref _ device _ normal _ gap.png", 60, 2, 33, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
        
    }


    ; === DEVICE : NORMAL AIR ===
    if chkDevNormAir.Visible && chkDevNormAir.Value {
    send "l : a"
            if !searchImage2(allimagepath "pref _ device _ normal _ air - søg.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }
    send "{Enter}"
            if !searchImage2(allimagepath "pref _ device _ normal _ air.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }    
    }


    ; === NO LEAKAGE ===


    if chkNoLeakage.Visible && chkNoLeakage.Value {
        send "leak"
            if !searchImage2(allimagepath "No sign of leakage søg.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }


        Click
            if !searchImage2(allimagepath "No sign of leakage.png", 60, 2, 2, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }
    }

    if chkEmptyPartly.Visible && chkEmptyPartly.Value {
        send "y/"
        if !searchImage2(allimagepath "empty partly empty søg.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }
        send "{Enter}"
        if !searchImage2(allimagepath "empty partly empty.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }
    }


    if chkPhotoVideo.Visible && chkPhotoVideo.Value {
        send "pho"
        if !searchImage2(allimagepath "photo video søg.png", 60, 2, 2, 100, 50)
        {
            MsgBox "not found"
            return  
        }
        send "{Enter}"
        if !searchImage2(allimagepath "photo video.png", 60, 2, 2, 100, 50)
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
         if !searchImage2(allimagepath "add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    }
    Click
    sleep 100



if !searchImage2(allimagepath "udfyld resultcode.png", 100, 52, 40, 100, 50)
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
if !searchImage2(allimagepath "udfyld resultcode.png", 70, 52, 30, 1, 1)
    {
       if !searchImage2(allimagepath "add record - result code2.png", 70, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    if !searchImage2(allimagepath "udfyld resultcode.png", 70, 52, 30, 10, 50)
    {
        MsgBox "not foundgfdgd"
        return
    }

    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her

    click
    sleep 200
    send "ct - dev"
    if !searchImage2(allimagepath "søg Normal product - device.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
    sleep 200

    
    if !searchImage2(allimagepath "Normal product - device.png", 100, 52, 40, 100, 50)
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

if !searchImage2(allimagepath "add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2(allimagepath "udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "air"

    if !searchImage2(allimagepath "air - søg.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    send "{Enter}"
    if !searchImage2(allimagepath "air.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Tab}"
    søgognaviger("air - hand")
    søgognaviger("add rec")

    sleep 1000
        if !searchImage2(allimagepath "air - edit.png", 100, -5, 0, 100, 50)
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

 if !searchImage2(allimagepath "add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2(allimagepath "udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
        send "bul"
    if !searchImage2(allimagepath "Bulging rubber membrane - søg.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    send "{Enter}"
    if !searchImage2(allimagepath "Bulging rubber membrane.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Tab}"
    søgognaviger("ng - hand")
    søgognaviger("add rec")

    sleep 1000
        if !searchImage2(allimagepath "Bulging rubber membrane - edit.png", 100, -5, 0, 100, 50)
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
    
 if !searchImage2(allimagepath "add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2(allimagepath "udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "sa"
    if !searchImage2(allimagepath "søg no sample available drug.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
        if !searchImage2(allimagepath "no sample avaiable drug.png", 40, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    }

        ; === No Sample - Drug ===
    if chkNoSampleDevice.Visible && chkNoSampleDevice.Value {
    søgognaviger("Corrective Actions")

 if !searchImage2(allimagepath "add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2(allimagepath "udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "sa"
    if !searchImage2(allimagepath "no sample avaiable device søg.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
        if !searchImage2(allimagepath "no sample avaiable device.png", 40, 52, 40, 100, 50)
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

 if !searchImage2(allimagepath "add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2(allimagepath "udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "ad"
    if !searchImage2(allimagepath "no additional - drug søg.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
        if !searchImage2(allimagepath "no additional - drug.png", 100, 52, 40, 100, 50)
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

 if !searchImage2(allimagepath "add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2(allimagepath "udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "ad"
    if !searchImage2(allimagepath "no additional - device søg.png", 100, 0, 0, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    
        if !searchImage2(allimagepath "no additional - device.png", 100, 0, 0, 100, 50)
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

 if !searchImage2(allimagepath "add record - result code2.png", 10, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her
    Click
if !searchImage2(allimagepath "udfyld resultcode.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }

    click
    sleep 100
    send "gap"
    
    
if !searchImage2(allimagepath "Gap - søg.png", 100, 52, 40, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    send "{Enter}"
    if !searchImage2(allimagepath "Gap.png", 100, 52, 40, 100, 50)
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

if !searchImage2(allimagepath "udfyld resultcode.png", 70, 52, 30, 5, 50)
    {
       if !searchImage2(allimagepath "add record - result code2.png", 70, 52, 3, 100, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "not found"
        return  ; Stop scriptet her
    }
    Click
    if !searchImage2(allimagepath "udfyld resultcode.png", 70, 52, 30, 100, 50)
    {
        MsgBox "not foundgfdgd1"
        return
    }

    }

    ; Hvis billedet Ikke BLEV fundet, fortsæt her

    click
    sleep 200
    send "no ex"
    if !searchImage2(allimagepath "no examination possible - device søg.png", 70, 0, 0, 100, 50)
    {
        MsgBox "not foundgfdgd2"
        return
    }
    Click
    if !searchImage2(allimagepath "no examination possible - device.png", 70, 0, 0, 100, 50)
    {
        MsgBox "not foundgfdgd3"
        return
    }  
    }




    ; Efter Result Code
    sleep 200
    søgognaviger("naliza")
    

    if !searchImage2(allimagepath "additional corrective.png", 90, 52, 40, 100, 50)
        {
            ; Hvis billedet IKKE blev fundet
            MsgBox "not found"
            return  ; Stop scriptet her
        }


    ; Checker om CAPA IKKE er udfyld
    if !searchImage2(allimagepath "no capa udfyldt.png", 90, 52, 40, 1, 1)
        {
        ; Hvis CAPA IKKE er udfyldt, udfyldes det
        Click
        Sleep 200
        send "n"
        if !searchImage2(allimagepath "no capa udfyld.png", 90, 52, 40, 100, 50)
            {
                MsgBox "not found"
                return
            }
            send "{Enter}"
    
        ; Checker igen om CAPA IKKE er udfyld
    if !searchImage2(allimagepath "no capa udfyldt.png", 10, 52, 40, 100, 50)
        {
            MsgBox "not found"
            return 
        }
        send "{Tab 2}"
        }
    send "{Tab 1}"
    myGui.Show()
    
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



; --- Indhold for Tab 2 ---
tabs.UseTab(2)
myGui.Add("Text",, "Dette er Tab 2")


; === Cracked long texts ===
myGui.SetFont("s10 norm", "Segoe UI")  ; s10 = size 10, norm = not bold
myGui.Add("Text", , "Crack long setups")
; Filling department
btnFillingdept := myGui.Add("Button", "w180", "Filling Department")
btnAssemblydept := myGui.Add("Button", "w180", "Assembly Department")
btnPackagingdept := myGui.Add("Button", "w180", "Packaging Department")
btnAssemblyPackaging := myGui.Add("Button", "w180", "Assembly/Packaging")
btnFillingAssemblyPackaging := myGui.Add("Button", "w180", "Filling/Assembly/Packaging")



; Filling Department Button
btnFillingdept.OnEvent("Click", StartFillingdept)
StartFillingdept(*) {
    A_Clipboard := "Please determine whether the observed cracks originate from the filling process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* DV review with focus on cracks`n* Visual inspection of all relevant reserve/retain samples of the involved batch available at your site for cracks.`n `nAccording to the investigation result, either assign:`n* The result code “Glass : Cracks - Filling” if the fault observed is due to the filling process`n* -or- the result code “General : Forwarded for further Investigation and Conclusion” if the fault observed is NOT due to the filling process."
}

; Assembly Department Button
btnAssemblydept.OnEvent("Click", StartAssemblydept)
StartAssemblydept(*) {
    A_Clipboard := "Please determine whether the observed cracks originate from the assembly process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* DV review with focus on cracks`n* Visual inspection of at least one reserve/retain sample of the involved batch at your site for cracks.`n`nAccording to the investigation result, either assign:`n* The result code “Glass : Cracks - Assembly” if the fault observed is due to the assembly process`n* -or- the result code “General : Forwarded for further Investigation and Conclusion” if the fault observed is NOT due to the assembly process."
}

; Packaging Department Button
btnPackagingdept.OnEvent("Click", StartPackagingdept)
StartPackagingdept(*) {
    A_Clipboard := "Please determine whether the observed cracks originate from the packaging process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* DV review with focus on cracks`n* Visual inspection of all reserve/retain samples of the involved batch at your site for cracks, if available.`n`nThe filling and assembly departments have investigated the complaint sample(s) and rejected the fault to be due to their processes. Therefore, according to the investigation result in the packaging department, either:`n* Tick “New fault investigation” along with a short description if the fault observed is due to the packaging process`n* -or- assign a result code describing a handling fault."
}

; Assembly / Packaging Department Button
btnAssemblyPackaging.OnEvent("Click", StartAssemblyPackaging)
StartAssemblyPackaging(*) {
    A_Clipboard := "Determine whether the observed cracks originate from the assembly or packaging process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* NC review with focus on cracks`n* Visual inspection of a few reserved samples of the involved batches at your site for cracks.`n`nThe filling department has investigated the complaint sample(s) and rejected the fault to be due to their process. Therefore, according to the investigation result in the assembly and packaging departments, either assign:`n* The result code “Glass : Cracks - Assembly” if the fault observed is due to the assembly process`n* Tick “New fault investigation” along with a short description if the fault observed is due to the packaging process`n* -or- a result code describing a handling fault."
}

; Filling / Assembly / Packaging Department Button
btnFillingAssemblyPackaging.OnEvent("Click", StartFillingAssemblyPackaging)
StartFillingAssemblyPackaging(*) {
    A_Clipboard := "Please determine whether the observed cracks originate from the filling, assembly or packaging process by performing the following investigations:`n* Visual examination of the complaint sample(s)`n* Batch record review with focus on cracks`n* DV review with focus on cracks`n* Visual inspection of all reserve/retain samples of the involved batches at your site for cracks.`n`nAccording to the investigation result, either assign:`n* The result code “Glass : Cracks - Filling” if the fault observed is due to the filling process`n* The result code “Glass : Cracks - Assembly” if the fault observed is due to the assembly process`n* Tick “New fault investigation” along with a short description if the fault observed is due to the packaging process`n* -or- a result code describing a handling fault."
}

; --- Indhold for Tab 3 ---
tabs.UseTab(3)
myGui.Add("Text",, "Dette er Tab 3. her står en grunding forklaring af brugen af toolet")

; --- Indhold for Tab 4, hotstring ---
tabs.UseTab(4)
myGui.Add("Text",, "Dette er Tab 4. her står en liste med hotstrings for use")

; Tilbage til default (ingen aktiv tab ved tilføjelse)
tabs.UseTab()

; Vis GUI
myGui.Show()
