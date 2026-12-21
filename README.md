# SCINC

## Scid with No Complications

SCINC is a work-in-progress effort to make Scid vs. PC easier to use by keeping the chess-database features that matter and reducing unnecessary complexity.

This repository currently starts from the Scid vs. PC source code. The simplification and rebranding are ongoing, so parts of the code and application may still use the original Scid vs. PC name and behavior.

## Build on Windows

The project's supported Windows build uses MinGW. Visual Studio can be used to browse and edit the source; build from an **MSYS2 MinGW 64-bit** terminal.

Install MSYS2, open its MinGW 64-bit terminal, and install the required packages:

```sh
pacman -S --needed mingw-w64-x86_64-gcc mingw-w64-x86_64-make mingw-w64-x86_64-tcl mingw-w64-x86_64-tk
```

From the repository directory, build the application:

```sh
cd /d/github/scinc
mingw32-make -f Makefile.mingw -j2 WINMODE=0 TCL_DIR=/mingw64 RC=windres
```

The build produces `scid.exe` and supporting command-line tools in the repository directory. Run `./scid.exe` from the same MinGW 64-bit terminal to start the application.

## Source and license

SCINC is based on [Scid vs. PC](https://sourceforge.net/p/scidvspc/code/HEAD/tree/). Review [COPYING](COPYING) and the notices for individual components before redistribution; some included components have separate licensing terms.
