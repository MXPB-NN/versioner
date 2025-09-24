

;Visual investigations
; x pens received:
::1p::
{Send "1 pen received:{enter 2}"
}
::2p::
{Send "2 pens received:{enter 2}A1:{enter 3}A2:{enter 3}"
}
::3p::
{Send "3 pens received:{enter 2}A1:{enter 3}A2:{enter 3}A3:{enter 3}"
}
::4p::
{Send "4 pens received:{enter 2}A1:{enter 3}A2:{enter 3}A3:{enter 3}A4:{enter 3}"
}
::5p::
{Send "5 pens received:{enter 2}A1:{enter 3}A2:{enter 3}A3:{enter 3}A4:{enter 3}A5:{enter 3}"
}
::6p::
{Send "6 pens received:{enter 2}A1:{enter 3}A2:{enter 3}A3:{enter 3}A4:{enter 3}A5:{enter 3}A6:{enter 3}"
}

;Visual investigations
::ety::
{
Send "Empty{Enter}"

}
::1ety::
{
Send "1 pen received{enter}Empty{enter}"
return
}
::2ety::
{
Send "2 pens received{enter}Both empty{enter}"
return
}

::bulg::
{send "Bulging rubber membrane{enter}"
return
}

::hazy::
{
    Send "Hazy sollution{Enter}"
return
}

::washer::
{send "Washer out of position{enter}"
return
}

::gap::
{send "Gap{enter}"
return
}

::no sign::
{send "No sign of leakage{enter}"
return
}


::snd::
{send "Solution and device appears normal{enter}"
return
}


::needle lodged::
{send "Needle lodged in alu cap{Enter}"
return
}

::needlemark::
{send "Needlemark in alucap{enter}"
return
}


::delam::
{send "Rubber membrane delaminated{enter}"
return
}

::no comp.::
{Send "No complaint on product"
return
}


::due to.::
{Send "due to empty cartridge"
return
}

::1 foreign::
{Send "1 foreign needle received - discarded."
return
}

::please investigate::
{send "Please investigate according to visual findings and complaint description."
return
}

; BTR kommentarer:
::insuff::
{
send "Assembly Batch record review OK in {Enter}Filling Batch record review OK in  " 
    return
}
::dosesele::
{
send "Assembly Batch record review OK in {enter}Pre-Assembly Batch record review OK in  "
return
}

::dose..::{
send "Please perform a dose accuracy test. Thanks"
return
}

;open downloads:
::dd..::
{
Run "C:\users\" A_UserName "\downloads"
return
}


::@@::
{
Send A_UserName "@novonordisk.com"
}





; Send besked til enten safety eller affiliate vedr invalidt batch number
::bnsafety::
{
    send "Dear Affiliate/Safety{enter}The provided batch number seems to be invalid. Kindly obtain a valid batch number if possible."
return
}
; Send besked CCC vedr invalidt batch number
::bncc::
{
send A_YYYY '.' A_MM '.' A_DD '/MXPB: Awaiting safety/affiliate to obtain valid batch number'
return
}



;date
::date.::

{
    send A_YYYY '.' A_MM '.' A_DD '/MXPB: '

return
}

::.now::
{
    send A_YYYY '.' A_MM '.' A_DD '   ' A_Hour '.' A_Min 

return
}

; Personal info
::infosafety::Dear Affiliate/Safety,{enter}Kindly redact personal information such as Age, BMI, height, weight, full birthday date, Name of pharmacy, full addresses etc. from the complaint / safety description.{enter}Please store this information in the Reporter/Patient tab.
::infocc:: 
{
send A_YYYY '.' A_MM '.' A_DD '/MXPB: Awaiting affiliate/safety to remove personal data'
return
}
::1nn::
{
Send "1 NN needle received{enter}"
return
}
::2nn::
{
Send "2 NN needles received{enter}"
return
}

::3nn::
{
Send "3 NN needles received{enter}"
return
}

::4nn::
{
Send "4 NN needles received{enter}"
return
}
