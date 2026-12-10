Option Explicit

Dim shell, fso, scriptDir, command
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
command = "cmd.exe /d /s /c """ & scriptDir & "\relaunch-antigravity.cmd"""

' Window style 0 keeps the helper console completely hidden.
shell.Run command, 0, False
