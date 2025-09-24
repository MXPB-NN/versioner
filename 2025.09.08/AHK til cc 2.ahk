#Include %A_ScriptDir%\Hotstrings.ahk
#Include %A_ScriptDir%\åben programmer og hjemmesider.ahk
#Include %A_ScriptDir%\functions.ahk

; !a:: ; Defines the Alt+A hotkey
; ^a:: ; Defines the Ctrl+A hotkey
; #a:: ; Defines the Win+A hotkey
; +a:: ; Defines the Shift+A hotkey

; ctrl + u åbner elements til UIA i Edge
;brug switch istedet for if else
;funtioner for gentagelser 


; Termination of scipt with Ctrl + Escape
^ESC:: ExitApp


; Reload script. Usefull for when programming
~^s::
{Sleep 100
Reload
return
}

;copy mouse coordinates to clipboard
;^b::
;{CopyClipboardCoordinates
;}



; #region Complaint tab

!q:: ; Søg efter specifikke complaint codes
{
ComplaintCodesChecker
}

^q:: ; Søg efter sensitive data
{SensitiveDataChecker
}


; activates excel, fills out the chosen cell with color Red,  
!h::
{
    OpenNewCaseFromExcel
}
; #endregion


; #region batch evaluation and drilldown


; Drill down batch number, stops when a UNI number is found
^3::
{
BatchDrilldown
return
}

;Fill out manufacturing site
^+v:: {
UdfyldManufacturingSite
}



; find correct batch number from batch number list
!.::
{BatchnumberChecker
}
; #endregion




; #region Create CCC investigaion

::knx::
{UnknownBatchNoInvestigation
}

; Create investigation
^i::
{create_investigation
}



; Fill out correct number of samples in CCC investigation, route to investigation phase, create and evaluate Batch trend report.
!1::sampleAmount("1")
!2::sampleAmount("2")
!3::sampleAmount("3")
!4::sampleAmount("4")
!5::sampleAmount("5")
!6::sampleAmount("6")
!7::sampleAmount("7")
!8::sampleAmount("8")
!9::sampleAmount("9")
!0::sampleAmount("0", 6, false)  ; præcis 9 tabs før første "0"
; #endregion



; #region after investigations have been created and filled


;Sæt NN investigator fra forside
^n::
{NNInvestigator
}

; creates a new path in the sampletracking log  
::sampleid:: 
{
nyt_sampleID
}


; Routes the case to Approval phase, reopens case, navigates to "Product tab", approves up to 5 subforms, 
; creates summary (normal or extended), assigns relevant recipients of the case summary 
::app1::
{approve
}
; #endregion

!<::
{
    pw
}

^y::
{
    
; Check that "Samples to investigate is filled"
    if searchImage("C:\\Users\\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\number of samples to investigate.png", 20, 52, 3, 3, 3)
        {
            MsgBox "Samples not filled"
            return
        }
}




sampleAmountforskel(key)
{
    send "123"
    sleep 500
    send key
    send "Tab"
    return
}

^5::sampleAmountforskel("5")


















#Requires AutoHotkey v2.0
global selectedKey := ""

sampleAmountforskel2(key1, inputKey, preLoopCount := 3, space := true) {
    loop preLoopCount {
        Send "{Tab}"
    }
    if space {
        ToolTip "hej"
        sleep 1000
        send "{Space}"
    }
    sleep 100
    loop 3 {
        tap10sec()  ; Kald til tap10sec funktionen
    }
    send key1
    tap10sec()  ; Kald til tap10sec igen
    Send inputKey
    sleep 200
}

handleKey(key1, preLoopCount := 7, space := true) {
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
        sampleAmountforskel2(key1, newInput, preLoopCount, space)  
    } else {
        ToolTip "Ingen knap valgt" 
        Sleep 1000
        ToolTip()  ; Fjern tooltip
    }
    return
}

^6::handleKey("6")
^7::handleKey("7")
^8::handleKey("8")
^9::handleKey("9")
^0::handleKey("0", 6, false)





testfunk(boxcheck := true) {

    send "hello"
    if boxcheck {
        MsgBox "hi"
    }
return
}
::test::
{   
testfunk(false)
}

::test2::
{
    testfunk(true)
}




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


^g::
{
    if !searchImage2("C:\\Users\MXPB\\OneDrive - Novo Nordisk\\Desktop\\VS code\\screenshots\\testskrald.png", 100, 10, 45, 120, 50, true)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "fodasdrkert side"
        return  ; Stop scriptet her
    }
    Sleep 100
return
}




