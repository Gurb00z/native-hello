# Prebuilds Directory

This directory contains pre-compiled `.node` files for different platforms.

## Current Status

- ✅ `linux-arm64/hello.node` - Compiled and ready
- ⏳ `win32-x64/hello.node` - Needs to be built on Windows

## Building for Windows

See [BUILD_WINDOWS.md](../BUILD_WINDOWS.md) in the native directory for complete instructions.

Quick summary:
```bash
# On Windows machine in native/ directory:
npx node-gyp configure --target-platform=win32 --target-arch=x64
npx node-gyp build --target-platform=win32 --target-arch=x64
# Copy build/Release/hello.node to prebuilds/win32-x64/
```

## Platform Reference

| Platform | Directory | Status |
|----------|-----------|--------|
| Linux ARM64 | `linux-arm64/` | ✅ Ready |
| Linux x64 | `linux-x64/` | - |
| macOS arm64 | `darwin-arm64/` | - |
| macOS x64 | `darwin-x64/` | - |
| Windows x64 | `win32-x64/` | ⏳ Needs build |
| Windows arm64 | `win32-arm64/` | - |

To add support for other platforms, build on that platform and copy the `.node` file to the appropriate directory.
