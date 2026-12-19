#!/bin/bash
# Builds MiniSupport.dylib (arm64, iOS 12+) without Xcode: clang + ld64.lld
# against the hand-written .tbd stubs in tbd/.
set -e
cd "$(dirname "$0")"
mkdir -p build
CFLAGS="-target arm64-apple-ios12.0 -nostdlibinc -O2 -fno-stack-protector -fvisibility=hidden -Wall -Wno-unused-function"
for f in src/*.c; do
  clang-18 $CFLAGS -c "$f" -o "build/$(basename "${f%.c}").o"
done
ld64.lld-18 -arch arm64 -platform_version ios 12.0 16.0 -dylib \
  -install_name @executable_path/Frameworks/MiniSupport.dylib \
  -o build/MiniSupport.dylib build/*.o tbd/*.tbd
echo "built build/MiniSupport.dylib"
