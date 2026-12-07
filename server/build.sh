#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if command -v xbuild >/dev/null; then
    builder=xbuild
elif command -v msbuild >/dev/null; then
    builder=msbuild
else
    echo 'Install mono-complete (including xbuild) before building.' >&2
    exit 1
fi
(cd source && "$builder" MCGalaxy.sln /p:Configuration=Release /p:Platform=x86)
for file in MCGalaxy.exe MCGalaxyCLI.exe MCGalaxy_.dll; do
    test -s "source/bin/Release/$file"
done
for file in MCGalaxy.exe MCGalaxyCLI.exe MCGalaxy_.dll; do
    cp "source/bin/Release/$file" runtime/
done
for file in MCGalaxy.exe.mdb MCGalaxyCLI.exe.mdb MCGalaxy_.dll.mdb; do
    if [[ -f "source/bin/Release/$file" ]]; then cp "source/bin/Release/$file" runtime/; fi
done
echo 'Build complete. Run: cd runtime && mono MCGalaxy.exe'
