^2::Reload
^Esc::ExitApp

~^s:: {
    Sleep 100
    Reload
    return
}
global scriptActive := true
global stopScript := false

^p:: {
    global stopScript
    stopScript := true
    ToolTip "Scriptet forsøges afbrudt..."
    SetTimer () => ToolTip(), -1500
}

^4:: {
    global scriptActive
    global stopScript
    stopScript := false  ; nulstil stopflag

    if !scriptActive {
        MsgBox "Scriptet er midlertidigt deaktiveret."
        return
    }

    MsgBox "Scriptet er AKTIVT"

    MouseMove 402, 1200
    Sleep 2400
    if stopScript {
        MsgBox "Scriptet blev afbrudt."
        return
    }

    MouseMove 1260, 400
    Sleep 2300
    if stopScript {
        MsgBox "Scriptet blev afbrudt."
        return
    }

    MouseMove 401, 1200
    Sleep 2200
    if stopScript {
        MsgBox "Scriptet blev afbrudt."
        return
    }

    MouseMove 1220, 400
    Sleep 2100
    if stopScript {
        MsgBox "Scriptet blev afbrudt."
        return
    }

    MouseMove 402, 1200
    Sleep 2500
    if stopScript {
        MsgBox "Scriptet blev afbrudt."
        return
    }

    MouseMove 1230, 400
    Sleep 2210
    if stopScript {
        MsgBox "Scriptet blev afbrudt."
        return
    }

    MsgBox "Scriptet er færdigt."
}



