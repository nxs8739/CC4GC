# ClassiCube-GC — Beta 2 HTTPS (source build)

Unofficial GameCube-focused fork of ClassiCube, based on the work of UnknownShadow200 and the ClassiCube contributors. See `license.txt`, `credits.txt`, and `source/third_party/` for original notices. AI-assisted modifications are disclosed in the source README.

The only functional change to client source relative to the approved Internet Beta MultiServer build is `source/src/LanMaster.h`: the master endpoint is now `https://master-server-beanzmc.duckdns.org`. The existing `/api` and `/register` paths are unchanged. Controller, DHCP/DNS, HTTP, assets and gameplay source are unchanged. The old LAN DOL/ELF are deliberately not included; the new binaries must be compiled on your working devkitPro/libogc2 installation.

## Build on Kubuntu

```bash
bash build.sh
```

This runs the original DNS ABI check and `make gamecube`, then copies `ClassiCube-gc.dol` and `ClassiCube-gc.elf` to this directory. Do not skip the ABI check. Beta 2 was compiled and initially hardware-tested by the maintainer. This public-source archive has only been statically checked; no compilation or execution was performed during sanitization.

Launch the new DOL on the GameCube when the HTTPS Beta 2 master and at least one game server are available. Register at `https://master-server-beanzmc.duckdns.org/register`. Use disposable beta credentials during beta testing. HTTPS is used for master-server communications only; ordinary Classic gameplay remains unencrypted TCP. Keep your Beta 1 DOL as a fallback. Upstream asset services remain unchanged. This is not a stable public release.

## Public source distribution

This package targets BEANZMC, not the official ClassiCube master. Use a BEANZMC account for authenticated play. The upstream source, build files, dependencies and notices are retained. Example credentials in a source comment were replaced with placeholders. No executable behavior was changed by public packaging.

Keep the package directory structure intact when importing it into Git. The upstream workflows are retained under `source/.github/` for reference; do not move them into the repository root or use upstream release automation without reviewing and adapting it.
