# C64 Starter Kit (macOS) — cc65 + VS Code + VICE

A clean starter project for building **Commodore 64** programs on **macOS** using:

- **cc65** toolchain (`cl65`, `cc65`, `ca65`, `ld65`)
- **VS Code** (editing, IntelliSense, build/run tasks)
- **VICE** emulator (`x64sc`) + disk tool (`c1541`)
- A simple **Makefile** workflow (`make`, `make run`, `make disk`)

This repo is meant to be a **starter kit** you can fork and turn into your own C64 game.

## What you get

- ✅ Working “hello/game loop” C program (`src/main.c`)
- ✅ One-command build into a C64 **PRG**: `make`
- ✅ One-command run in VICE: `make run`
- ✅ Optional disk image **D64** build: `make disk`
- ✅ Debug artifacts (`.map`, `.dbg`, `.lbl`) for symbol lookup and debugging
- ✅ VS Code tasks pre-wired (build/run from the Command Palette)

## Requirements (macOS)

This starter kit targets **macOS** specifically.

### Xcode Command Line Tools
Open Terminal:

```bash
xcode-select --install
```

### Homebrew

If you don’t already have it:

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### Install tools (cc65 + VICE)

```bash
brew install cc65 vice
```

Sanity check:

```bash
cl65 --version
x64sc -version
c1541 -help
```

Note: Homebrew on Apple Silicon typically installs under /opt/homebrew.
On Intel Macs it’s usually /usr/local.

### Recommended VS Code extensions

Open VS Code → Extensions:

- C/C++ (Microsoft) — IntelliSense, navigation, diagnostics
- Makefile Tools (Microsoft) — convenient Make integration (optional)
- A 6502/ca65 syntax extension (optional, if you add assembly)

### Project layout

```bash
mygame/
  src/                 # C source files (and optional ASM later)
    main.c
  assets/              # sprites/charset/music (your pipeline later)
  build/               # generated outputs (ignored by git)
  .vscode/              # VS Code tasks + IntelliSense config
    tasks.json
    c_cpp_properties.json
  Makefile
  .gitignore
  README.md
```

### Quick start

**Build a PRG**

From the repo root:

```bash
make
```

Output:
- build/mygame.prg — the C64 program
- build/mygame.map — linker map (addresses, segments
- build/mygame.dbg — debug info for tools
- build/mygame.lbl — label file (for VICE monitor symbol loading)

**Run in VICE**

```bash
make run
```

This launches x64sc and autostarts the PRG.

**Build a disk image (D64)**

```bash
make disk
```

Output:
- build/mygame.d64 — a disk image containing your program

Run it:

```bash
make run-disk
```

### Using VS Code (build/run without leaving the editor)

**Build (Cmd+Shift+B)**

This project includes VS Code tasks.
- Press Cmd+Shift+B → builds the PRG (make all)
- Or open Command Palette (Cmd+Shift+P) → Tasks: Run Task
  - “Build (PRG)”
  - “Build (D64)”
  - “Run (PRG in VICE)”
  - “Run (D64 in VICE)”

**Fixing “cannot open source file c64.h” in VS Code**

If you see red squiggles like:

cannot open source file “c64.h”

That’s VS Code IntelliSense not knowing where cc65 headers live.
1. Find cc65 install path:

```bash
brew --prefix cc65
```

2. Ensure .vscode/c_cpp_properties.json includes cc65 headers:
   - Apple Silicon (common): /opt/homebrew/opt/cc65/share/cc65/include
   - Intel (common): /usr/local/opt/cc65/share/cc65/include

Example config (already included in this starter kit—adjust if needed):

```json
{
  "version": 4,
  "configurations": [
    {
      "name": "macOS-cc65",
      "intelliSenseMode": "macos-clang-arm64",
      "compilerPath": "/usr/bin/clang",
      "cStandard": "c89",
      "includePath": [
        "${workspaceFolder}/**",
        "/opt/homebrew/opt/cc65/share/cc65/include"
      ],
      "defines": [
        "__CC65__",
        "__C64__"
      ]
    }
  ]
}
```

Tip: set "cStandard": "c89" so IntelliSense doesn’t encourage C99-only syntax that cc65 rejects.

If it still doesn’t refresh:

- Cmd+Shift+P → C/C++: Reset IntelliSense Database

**About cc65 “C dialect” (important)**

cc65 is not a modern clang/gcc. It supports a more classic C style.

For example, don’t do this (C99-style declaration inside for):

```c
for (uint16_t i = 0; i < 8000; ++i) {}
```

Do this instead:

```c
uint16_t i;
for (i = 0; i < 8000; ++i) {}
```

**Makefile targets**

- make / make all — build PRG + debug artifacts
- make run — run PRG in VICE (x64sc -autostart)
- make disk — create D64 and write PRG into it (via c1541)
- make run-disk — run D64 in VICE
- make clean — remove build/

Open Makefile if you want to:
- rename the project
- add more source files
- add ASM files later (.s with ca65)
- change PAL/NTSC defaults or VICE args

**How to start your own game from this starter kit**

1. Rename the project
   - Edit PROJECT := mygame in the Makefile
2. Replace src/main.c
   - Keep it simple at first: clear screen, input loop, draw something
3. Add new C files
   - Put them in src/
   - Update SRC := ... in the Makefile (or expand to wildcards later)
4. Add assets
   - Place source assets in assets/
   - Add conversion steps later (sprites/charset/music pipelines differ)

