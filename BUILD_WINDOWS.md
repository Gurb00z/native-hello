# Building for Windows

## Prerequisites

On Windows, you need:
- Node.js (>=22.22.0) with build tools
- Python 3.x
- Visual Studio Build Tools or Visual Studio Community (with C++ support)

## Build Steps

1. Open Command Prompt or PowerShell in the native directory:
```bash
cd native
```

2. Configure for Windows x64:
```bash
npx node-gyp configure --target-platform=win32 --target-arch=x64
```

3. Build the native module:
```bash
npx node-gyp build --target-platform=win32 --target-arch=x64
```

4. The compiled `.node` file will be at:
```
native/build/Release/hello.node
```

5. Copy it to the prebuilds directory:
```bash
mkdir -p prebuilds\win32-x64
copy build\Release\hello.node prebuilds\win32-x64\
```

## Quick PowerShell Script

Run this in the `native/` directory:
```powershell
# Clean old build
if (Test-Path build) { Remove-Item -Recurse build }

# Configure and build
npx node-gyp configure --target-platform=win32 --target-arch=x64
npx node-gyp build --target-platform=win32 --target-arch=x64

# Copy to prebuilds
$dir = "prebuilds\win32-x64"
if (!(Test-Path $dir)) { New-Item -ItemType Directory $dir }
Copy-Item build\Release\hello.node $dir\
```

## Testing

After building, test that the plugin loads correctly:
```bash
cd ..
npm test
# or just try to load the plugin in OpenClaw
```

## Notes

- The `hello.node` file will log "привет от hello плагина!" when the plugin loads
- Make sure to commit the built `prebuilds/win32-x64/hello.node` to the repository
- The prebuilds structure allows the plugin to work on different platforms without rebuilding on end-user machines
