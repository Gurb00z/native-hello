#!/bin/bash

# Build script for Windows x64 using MinGW
# This script compiles the hello.c native module for Windows

set -e

echo "🔨 Building hello.node for Windows x64..."

# Get Node.js include path
NODE_INCLUDE=$(node -e "console.log(require('path').dirname(require.resolve('node')))/include/node" 2>/dev/null || echo "/usr/include/node")

# MinGW compiler settings for Windows x64
COMPILER="x86_64-w64-mingw32-gcc"
COMPILER_FLAGS="-O3 -fPIC -DNAPI_VERSION=8 -DNODE_GYP_MODULE_NAME=hello -DBUILDING_NODE_EXTENSION"
INCLUDE_FLAGS="-I$NODE_INCLUDE"

# Output settings
OUTPUT_DIR="Release"
OBJECT_FILE="$OUTPUT_DIR/hello.o"
OUTPUT_FILE="$OUTPUT_DIR/hello.node"

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Compile
echo "   Compiling hello.c..."
$COMPILER $COMPILER_FLAGS $INCLUDE_FLAGS -c src/hello.c -o "$OBJECT_FILE"

# Link
echo "   Linking hello.node..."
x86_64-w64-mingw32-gcc -shared "$OBJECT_FILE" -o "$OUTPUT_FILE"

# Copy to prebuilds
echo "   Copying to prebuilds/win32-x64/..."
mkdir -p ../prebuilds/win32-x64
cp "$OUTPUT_FILE" ../prebuilds/win32-x64/hello.node

echo "✅ Done! Windows x64 module: $(ls -lh ../prebuilds/win32-x64/hello.node | awk '{print $5}')"
