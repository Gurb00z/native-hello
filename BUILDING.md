# Building native-hello Plugin

## Quick Start

The plugin includes pre-built `.node` files for different platforms:

```bash
npm install
# Plugin is ready to use!
```

## For Development / Building

### Prerequisites

- Node.js >= 22.22.0
- Python 3.x
- Build tools for your platform

### Linux/macOS

```bash
cd native/
npm install
npx node-gyp configure
npx node-gyp build
```

The compiled `.node` will be at `build/Release/hello.node`.

### Windows

On a Windows machine:

```bash
cd native/
npm install
npx node-gyp configure --target-platform=win32 --target-arch=x64
npx node-gyp build --target-platform=win32 --target-arch=x64
```

Then copy `build\Release\hello.node` to `prebuilds\win32-x64\`.

Or use the PowerShell script:

```powershell
cd native
npx node-gyp configure --target-platform=win32 --target-arch=x64
npx node-gyp build --target-platform=win32 --target-arch=x64
if (!(Test-Path "prebuilds\win32-x64")) { New-Item -ItemType Directory "prebuilds\win32-x64" }
copy build\Release\hello.node prebuilds\win32-x64\
```

## Structure

```
native/
├── src/
│   └── hello.c         # Native C code (with logging)
├── prebuilds/
│   ├── linux-arm64/
│   │   └── hello.node  # Pre-built for Linux ARM64
│   └── win32-x64/
│       └── hello.node  # Pre-built for Windows x64 (needs to be built on Windows)
├── binding.gyp         # node-gyp configuration
└── build-win64.sh      # Build script for MinGW (experimental)
```

## What hello.c Does

The native module logs "привет от hello плагина!" to the console when loaded and provides a `greet()` function that returns a greeting string.

## Troubleshooting

### "Cannot find module node_api.h"

Make sure you have the Node.js development headers installed and node-gyp can find them.

### Windows build fails

- Ensure you have Visual Studio Build Tools installed (not just Node.js)
- Make sure Python 3 is installed and in PATH
- Try: `npm install --global windows-build-tools`

### Plugin won't load on Windows

The Windows `.node` file must be built on Windows (or in a Windows Docker container) because:
- Node.js for Windows uses MSVC-specific ABI
- Cross-compiling from Linux with MinGW causes incompatibilities
- The .node file format includes platform-specific headers

Build on Windows machine with proper Node.js headers for Windows.
