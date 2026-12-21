@echo off
setlocal

if not defined MSYS2_ROOT set "MSYS2_ROOT=C:\msys64"
set "MINGW64_ROOT=%MSYS2_ROOT%\mingw64"
set "TCL_LIBRARY=%MINGW64_ROOT%\lib\tcl8.6"
set "TK_LIBRARY=%MINGW64_ROOT%\lib\tk8.6"

if not exist "%MINGW64_ROOT%\bin\libwinpthread-1.dll" (
	echo MinGW runtime not found under "%MINGW64_ROOT%".
	echo Set MSYS2_ROOT to your MSYS2 installation folder.
	exit /b 1
)
if not exist "%TCL_LIBRARY%\init.tcl" (
	echo Tcl scripts not found under "%TCL_LIBRARY%".
	exit /b 1
)
if not exist "%TK_LIBRARY%\tk.tcl" (
	echo Tk scripts not found under "%TK_LIBRARY%".
	exit /b 1
)

set "PATH=%MINGW64_ROOT%\bin;%PATH%"
cd /d "%~dp0.."
"%~dp0scid.exe" %*
