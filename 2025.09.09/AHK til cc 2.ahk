#Include %A_ScriptDir%\Hotstrings.ahk
#Include %A_ScriptDir%\programmer og hjemmesider.ahk
#Include %A_ScriptDir%\functions.ahk
#Include %A_ScriptDir%\extragui.ahk

; !a:: ; Defines the Alt+A hotkey
; ^a:: ; Defines the Ctrl+A hotkey
; #a:: ; Defines the Win+A hotkey
; +a:: ; Defines the Shift+A hotkey

; ctrl + u åbner elements til UIA i Edge
;brug switch istedet for if else
;funtioner for gentagelser 


; Termination of scipt with Ctrl + Escape
^ESC:: ExitApp

;Check correct scale
Scalechecker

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
; sampleamout
!1::handleKey("1")
!2::handleKey("2")
!3::handleKey("3")
!4::handleKey("4")
!5::handleKey("5")
!6::handleKey("6")
!7::handleKey("7")
!8::handleKey("8")
!9::handleKey("9")
!0::handleKey("0", false)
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



::test::
{
    Sleep 1000
if !searchImage2("H:\screenshots\test.png", 150, 0, 20, 12, 50)
    {
        ; Hvis billedet IKKE blev fundet
        MsgBox "det virker ikke :("
        return  ; Stop scriptet her
    }
    MsgBox "det virker! :D"
    return
}







