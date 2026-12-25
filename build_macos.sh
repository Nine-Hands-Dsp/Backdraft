#!/bin/bash
# Backdraft : compilation locale macOS (binaire universel). ./build_macos.sh install : copie dans ~/Library/Audio/Plug-Ins/VST3
set -e
cd "$(dirname "$0")"
cmake -B build -DCMAKE_BUILD_TYPE=Release -DCMAKE_OSX_ARCHITECTURES="arm64;x86_64"
cmake --build build --config Release --parallel 4
rm -rf dist && mkdir dist
B=$(ls -d build/Backdraft_artefacts/VST3/Backdraft.vst3 build/Backdraft_artefacts/Release/VST3/Backdraft.vst3 2>/dev/null | head -1)
codesign --force --deep --sign - "$B"
ditto "$B" dist/Backdraft.vst3
echo "Fini : dist/Backdraft.vst3"
if [ "$1" = "install" ]; then ditto dist/Backdraft.vst3 ~/Library/Audio/Plug-Ins/VST3/Backdraft.vst3; echo "Installe."; fi
