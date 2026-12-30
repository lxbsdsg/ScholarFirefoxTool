Option Explicit

Dim shell, fso, scriptPath, command, index, argument
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

scriptPath = fso.BuildPath(fso.GetParentFolderName(WScript.ScriptFullName), "src\Start-ScholarFirefox.ps1")
command = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & scriptPath & """"

For index = 0 To WScript.Arguments.Count - 1
    argument = Replace(WScript.Arguments(index), """", "\""")
    command = command & " """ & argument & """"
Next

shell.Run command, 0, False
