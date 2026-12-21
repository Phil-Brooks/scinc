Option Explicit

Dim fso, shell, processEnv, binDir, appRoot, msys2Root, mingwBin, tclRoot
Dim exePath, commandLine, argument

Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
binDir = fso.GetParentFolderName(WScript.ScriptFullName)
appRoot = fso.GetParentFolderName(binDir)

msys2Root = shell.ExpandEnvironmentStrings("%MSYS2_ROOT%")
If msys2Root = "%MSYS2_ROOT%" Then msys2Root = "C:\msys64"

mingwBin = binDir
If Not fso.FileExists(mingwBin & "\libwinpthread-1.dll") Then
    mingwBin = msys2Root & "\mingw64\bin"
End If
If Not fso.FileExists(mingwBin & "\libwinpthread-1.dll") Then
    Fail "MinGW runtime not found. Place libwinpthread-1.dll beside SCINC or set MSYS2_ROOT to your MSYS2 installation folder."
End If

exePath = binDir & "\scid.exe"
If Not fso.FileExists(exePath) Then Fail "SCINC executable not found: " & exePath

tclRoot = appRoot & "\lib"
If Not fso.FileExists(tclRoot & "\tcl8.6\init.tcl") Or Not fso.FileExists(tclRoot & "\tk8.6\tk.tcl") Then
    tclRoot = msys2Root & "\mingw64\lib"
End If
If Not fso.FileExists(tclRoot & "\tcl8.6\init.tcl") Then
    Fail "Tcl scripts not found. Set MSYS2_ROOT to your MSYS2 installation folder."
End If
If Not fso.FileExists(tclRoot & "\tk8.6\tk.tcl") Then
    Fail "Tk scripts not found. Set MSYS2_ROOT to your MSYS2 installation folder."
End If

Set processEnv = shell.Environment("PROCESS")
processEnv("TCL_LIBRARY") = tclRoot & "\tcl8.6"
processEnv("TK_LIBRARY") = tclRoot & "\tk8.6"
processEnv("PATH") = mingwBin & ";" & processEnv("PATH")
shell.CurrentDirectory = appRoot

commandLine = QuoteCommandArgument(exePath)
For Each argument In WScript.Arguments
    commandLine = commandLine & " " & QuoteCommandArgument(CStr(argument))
Next
shell.Run commandLine, 1, False

Sub Fail(message)
    MsgBox message, vbCritical, "SCINC startup error"
    WScript.Quit 1
End Sub

Function QuoteCommandArgument(value)
    Dim result, backslashes, i, character
    result = """"
    backslashes = 0
    For i = 1 To Len(value)
        character = Mid(value, i, 1)
        If character = "\" Then
            backslashes = backslashes + 1
        ElseIf character = """" Then
            result = result & String(backslashes * 2 + 1, "\") & """"
            backslashes = 0
        Else
            If backslashes > 0 Then result = result & String(backslashes, "\")
            result = result & character
            backslashes = 0
        End If
    Next
    If backslashes > 0 Then result = result & String(backslashes * 2, "\")
    QuoteCommandArgument = result & """"
End Function
