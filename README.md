# SCINC

## Scid with No Complications

SCINC is a work-in-progress effort to make Scid vs. PC easier to use by keeping the chess-database features that matter and reducing unnecessary complexity.

This repository currently starts from the Scid vs. PC source code. The simplification and rebranding are ongoing, so parts of the code and application may still use the original Scid vs. PC name and behavior.

## Build on Windows

The project's supported Windows build uses MinGW. Visual Studio can be used to browse and edit the source; build from an **MSYS2 MinGW 64-bit** terminal. `Makefile.vc` is retained as an alternative but is not currently validated.

Install MSYS2, open its MinGW 64-bit terminal, and install the required packages:

```sh
pacman -S --needed mingw-w64-x86_64-gcc mingw-w64-x86_64-make mingw-w64-x86_64-tcl mingw-w64-x86_64-tk
```

From the repository directory, build the application:

```sh
cd /d/github/scinc
mingw32-make -f Makefile.mingw -j2 WINMODE=0 TCL_DIR=/mingw64 RC=windres
```

The build produces `bin/scid.exe`, `bin/scid.gui`, and supporting command-line tools in `bin`. Runtime assets remain in the repository root, so `bin` is not a standalone release bundle. From the MinGW 64-bit terminal, set Tcl/Tk's script paths and run the app:

```sh
export TCL_LIBRARY=/mingw64/lib/tcl8.6
export TK_LIBRARY=/mingw64/lib/tk8.6
./bin/scid.exe
```

To start it from File Explorer, double-click [`bin/run-scinc.vbs`](bin/run-scinc.vbs). It sets the Tcl/Tk and MinGW environment and launches SCINC without opening a command window. It uses the default MSYS2 location (`C:\msys64`); set `MSYS2_ROOT` first if MSYS2 is installed elsewhere.

On Windows, engine definitions are read from `config/engines.dat`. Set `Cmd` to the engine executable and `Dir` to its folder. This machine-specific runtime configuration is ignored by Git.

## Source and license

SCINC is based on [Scid vs. PC](https://sourceforge.net/p/scidvspc/code/HEAD/tree/). Review [COPYING](COPYING) and the notices for individual components before redistribution; some included components have separate licensing terms.
