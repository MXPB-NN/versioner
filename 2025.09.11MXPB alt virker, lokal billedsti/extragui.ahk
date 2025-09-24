

; === GUI SETUP ===
gui2 := Gui("+AlwaysOnTop +Resize", "NovoBot Ultra Max Pro 11")
gui2.SetFont("s10")
gui2.Add("Text", "w200", "")  ; Udvider GUI'en
; === Cracked long texts ===
gui2.SetFont("s10 norm", "Segoe UI")  ; s10 = size 10, norm = not bold
gui2.Add("Text", , "Main Gui")
; CC investigation
btnccinv := gui2.Add("Button", "w180", "CC investigation")
btnccinv.OnEvent("Click", CCInvestigationGUI)
btncrackedlong := gui2.Add("Button", "w180", "Cracked long setups")
btncrackedlong.OnEvent("Click", Crackedlongsetup)

CCInvestigationGUI(*) 
{
    gui2.Hide()
    gui3.Show("x200 y100")  ; Vis GUI3 ved klik på knappen og sæt position
}

Crackedlongsetup(*)
{
    gui2.Hide()
    ;gui3.Show()
}

; === Show the main GUI (gui2) first ===
gui2.Show("x200 y100")  ; Sætter position til x=200, y=100

; === GUI SETUP ===
gui3 := Gui("+AlwaysOnTop +Resize", "NovoBot Ultra Max Pro 11")
gui3.SetFont("s10")
gui3.Add("Text", "w200", "")  ; Udvider GUI'en
; === Cracked long texts ===
gui3.SetFont("s10 norm", "Segoe UI")  ; s10 = size 10, norm = not bold
gui3.Add("Text", , "CCC gui")
; CC investigation
btnccinv := gui3.Add("Button", "w180", "CC investigation")
btnccinv.OnEvent("Click", CCInvestigationGUI2)
returnbtn := gui3.Add("Button", "w180", "return")
returnbtn.OnEvent("Click", returntomain)
btncrackedlong := gui3.Add("Button", "w180", "Cracked long setups")
btncrackedlong.OnEvent("Click", Crackedlongsetup2)

CCInvestigationGUI2(*) 
{
    MsgBox "hide gui, show cc gui"
}

Crackedlongsetup2(*)
{
    MsgBox "hide gui, show cracked long setup"
}

returntomain(*)
{
    gui3.Hide()
    gui2.Show("x200 y100")  ; Vis GUI2 igen, sæt position ved visning
}

; === Show the second GUI (gui3) when needed ===