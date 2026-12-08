Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
Set lnk = sh.CreateShortcut(sh.SpecialFolders("Desktop") & "\MAKINAFACTORY.lnk")
lnk.TargetPath = dir & "\Abrir MAKINAFACTORY.bat"
lnk.IconLocation = dir & "\MAKINAFACTORY.ico"
lnk.WorkingDirectory = dir
lnk.WindowStyle = 7
lnk.Save
MsgBox "Listo. Ya tienes el icono de MAKINAFACTORY en el escritorio. No muevas esta carpeta de sitio.", 64, "MAKINAFACTORY"
