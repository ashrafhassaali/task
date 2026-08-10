Set WshShell = CreateObject("WScript.Shell")

folder = CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName)

scriptPath = folder & "\server.ps1"

WshShell.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & scriptPath & """", 0, False

WScript.Sleep 3000

WshShell.Run "http://127.0.0.1:8000/TaskManager.html"

Set WshShell = Nothing