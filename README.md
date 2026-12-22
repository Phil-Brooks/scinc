# SCINC

## Scid with No Complications

SCINC is a work-in-progress effort to make Scid vs. PC easier to use by keeping the chess-database features that matter and reducing unnecessary complexity.

This repository currently starts from the Scid vs. PC source code. The simplification and rebranding are ongoing, so parts of the code and application may still use the original Scid vs. PC name and behavior.

## Build on Windows

The supported build is native **64-bit Windows** using MinGW-w64; 32-bit and Linux cross-builds are not supported. Visual Studio can be used to browse and edit the source; the build itself runs from Windows PowerShell with the MSYS2 MinGW64 tools.

Install MSYS2 and the required packages from its MinGW 64-bit terminal:

```sh
pacman -S --needed mingw-w64-x86_64-gcc mingw-w64-x86_64-make mingw-w64-x86_64-tcl mingw-w64-x86_64-tk
```

From Windows PowerShell, build the application (adjust the repository path if needed):

```powershell
$env:Path = "C:\msys64\mingw64\bin;$env:Path"
Set-Location D:\Github\scinc
mingw32-make -f Makefile.mingw -j2
```

The build produces `bin/scinc.exe`, `bin/scinc.gui`, and `bin/scinc.res`, and stages the Tcl/Tk runtime from `runtime/tcl` into `bin`. `TCL_DIR` is still needed for Tcl/Tk development headers and link libraries. Other runtime assets remain in the repository root, so `bin` is not a standalone release bundle. The Windows executable locates Tcl/Tk scripts under `bin/lib` relative to itself. Run it directly from the repository root:

```powershell
.\bin\scinc.exe
```

On Windows, engine definitions are read from `config/engines.dat`. Set `Cmd` to the engine executable and `Dir` to its folder. This machine-specific runtime configuration is ignored by Git.

## Source and license

SCINC is based on [Scid vs. PC](https://sourceforge.net/p/scidvspc/code/HEAD/tree/). Review [COPYING](COPYING) and the notices for individual components before redistribution; some included components have separate licensing terms.
