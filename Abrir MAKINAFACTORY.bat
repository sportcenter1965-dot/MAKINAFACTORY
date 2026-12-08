@echo off
setlocal
set "APP=%~dp0MAKINAFACTORY.html"
set "URL=file:///%APP:\=/%"
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if exist "%EDGE%" goto edge
if exist "%CHROME%" goto chrome
start "" "%APP%"
goto fin
:edge
start "" "%EDGE%" --app="%URL%" --window-size=1100,820
goto fin
:chrome
start "" "%CHROME%" --app="%URL%" --window-size=1100,820
:fin
endlocal
