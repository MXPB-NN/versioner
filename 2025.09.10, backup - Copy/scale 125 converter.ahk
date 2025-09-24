#Requires AutoHotkey v2.0
 
; --- START GDI+ INIT ---
if !DllCall("gdiplus\GdiplusStartup", "ptr*", &pToken := 0, "ptr", buf := Buffer(16, 0), "ptr", 0)
    global GdipToken := pToken
else {
    MsgBox "Kunne ikke starte GDI+."
    ExitApp
}
OnExit (*) => DllCall("gdiplus\GdiplusShutdown", "ptr", GdipToken)
 
; Hjælpefunktioner
Gdip_CreateBitmapFromFile(filePath) {
    DllCall("gdiplus\GdipCreateBitmapFromFile", "wstr", filePath, "ptr*", &pBitmap := 0)
    return pBitmap
}
Gdip_GetImageWidth(pBitmap) {
    DllCall("gdiplus\GdipGetImageWidth", "ptr", pBitmap, "uint*", &w := 0)
    return w
}
Gdip_GetImageHeight(pBitmap) {
    DllCall("gdiplus\GdipGetImageHeight", "ptr", pBitmap, "uint*", &h := 0)
    return h
}
Gdip_CreateBitmap(w, h) {
    DllCall("gdiplus\GdipCreateBitmapFromScan0", "int", w, "int", h, "int", 0, "int", 0x26200A, "ptr", 0, "ptr*", &pBitmap := 0)
    return pBitmap
}
Gdip_GraphicsFromImage(pBitmap) {
    DllCall("gdiplus\GdipGetImageGraphicsContext", "ptr", pBitmap, "ptr*", &G := 0)
    return G
}
Gdip_SetInterpolationMode(G, mode) {
    DllCall("gdiplus\GdipSetInterpolationMode", "ptr", G, "int", mode)
}
Gdip_DrawImage(G, pBitmap, x, y, w, h) {
    DllCall("gdiplus\GdipDrawImageRectRectI"
        , "ptr", G, "ptr", pBitmap
        , "int", x, "int", y, "int", w, "int", h
        , "int", 0, "int", 0, "int", Gdip_GetImageWidth(pBitmap), "int", Gdip_GetImageHeight(pBitmap)
        , "int", 2, "ptr", 0, "ptr", 0, "ptr", 0)
}
Gdip_SaveBitmapToFile(pBitmap, filePath) {
    clsid := Buffer(16)
    DllCall("ole32\CLSIDFromString", "wstr", "{557cf406-1a04-11d3-9a73-0000f81ef32e}", "ptr", clsid) ; PNG encoder
    DllCall("gdiplus\GdipSaveImageToFile", "ptr", pBitmap, "wstr", filePath, "ptr", clsid, "ptr", 0)
}
Gdip_DeleteGraphics(G) => DllCall("gdiplus\GdipDeleteGraphics", "ptr", G)
Gdip_DisposeImage(pBitmap) => DllCall("gdiplus\GdipDisposeImage", "ptr", pBitmap)
 
; --- OPSKALERING ---
ScaleImage(inFile, outFile) {
    pBitmap := Gdip_CreateBitmapFromFile(inFile)
    if !pBitmap
        return false
 
    width  := Gdip_GetImageWidth(pBitmap)
    height := Gdip_GetImageHeight(pBitmap)
 
    newWidth  := Round(width * 1.25)
    newHeight := Round(height * 1.25)
 
    pNewBitmap := Gdip_CreateBitmap(newWidth, newHeight)
    G := Gdip_GraphicsFromImage(pNewBitmap)
    Gdip_SetInterpolationMode(G, 7) ; HighQualityBicubic
    Gdip_DrawImage(G, pBitmap, 0, 0, newWidth, newHeight)
 
    Gdip_SaveBitmapToFile(pNewBitmap, outFile)
 
    Gdip_DeleteGraphics(G)
    Gdip_DisposeImage(pNewBitmap)
    Gdip_DisposeImage(pBitmap)
    return true
}
 
; --- MAIN SCRIPT ---
#s:: ; Win+S starter processen
{
    folder := FileSelect("D", , "Vælg en mappe med billeder")
    if !folder
        return
 
    outFolder := folder "\scale 125"
    DirCreate(outFolder)
 
    files := []
    Loop Files, folder "\*.{png,jpg,jpeg}", "R"
        files.Push(A_LoopFileFullPath)
 
    if files.Length = 0 {
        MsgBox "Ingen billeder fundet i mappen."
        return
    }
 
    total := files.Length
    processed := 0
 
    ; GUI Progressbar
    gui := Gui("+AlwaysOnTop", "Scaling images")
    gui.Add("Text",, "Scaling " total " billeder...")
    prog := gui.Add("Progress", "w300 h25", 0)
    gui.Show()
 
    for file in files {
        processed++
        outFile := outFolder "\" RegExReplace(file, "^.*\\") ; behold filnavn
        ScaleImage(file, outFile)
 
        percent := Round((processed / total) * 100)
        prog.Value := percent
        gui.Text := "Scaling " processed " / " total " billeder..."
        Sleep 50 ; for at GUI kan følge med
    }
 
    gui.Destroy()
    MsgBox "Færdig! " total " billeder skaleret til:" . "`n" outFolder
}