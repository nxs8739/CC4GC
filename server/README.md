# MCGalaxy-GC — Beta 2 HTTPS (multi-server registration)

Unofficial companion for the independent ClassiCube-GC network. MCGalaxy is based on MCForge source code. See `LICENSE`, `LICENSE.txt`, and the corresponding full source for licensing and attribution.

Both heartbeat and authentication URLs use `https://master-server-beanzmc.duckdns.org/heartbeat`, without a shared master key. Public listing is enabled so this server appears in the authenticated list. Independent operators may change their server name and gameplay port; each public IPv4/port pair is registered separately. The listener binds IPv4 `0.0.0.0` on TCP 25565. Name verification remains enabled, including LAN clients. The existing Beta 1 source edit is permitting `-` in the existing HeartbeatURL validator, which otherwise rejects the chosen hostname and falls back to the official service. Old LAN runtime executables/core DLL are removed so they cannot accidentally be launched with the new URL. Four obsolete upstream release binaries in `source/Uploads` have been removed from this public-source package; the upstream version metadata and readme are retained.

## Build on Linux

```bash
bash build.sh
```

Use your existing Mono toolchain (`mono-complete`, including xbuild). This builds the Release/x86 solution and copies the matching GUI, CLI and core DLL to `runtime/`, preserving the configuration and runtime dependencies. Beta 2 was compiled and initially tested by the maintainer. This public-source archive has only been statically checked; no compilation or execution was performed during sanitization.

## Launch manually

```bash
cd runtime
mono MCGalaxy.exe
```

Alternatively: `mono MCGalaxyCLI.exe`. If hosting behind NAT, forward TCP 25565 to the game server and permit it through your host firewall. The public master is operated separately; you do not need to install a master server. It learns your public IPv4 from the heartbeat. LAN connections to the advertised WAN address require NAT loopback or a separate local direct-connect test.

The supplied runtime configuration no longer contains a shared heartbeat key. The master server package remains private. Before distributing a runtime you have used, remove any operator-specific credentials, administrative data, player data and worlds you do not intend to share. No original LAN account database or worlds are included. Use disposable test passwords during live validation. HTTPS is used for the master-server heartbeat and authentication service; ordinary gameplay remains unencrypted TCP. No C# source or runtime dependency has changed relative to the approved MultiServer Beta 1.

## Keep an existing Beta 1 game world

If your existing MultiServer game server is already compiled and working, you do not need to rebuild or copy its world. Stop MCGalaxy cleanly, then run the following in its existing `runtime` directory (the one containing `MCGalaxy.exe`). It keeps a one-time backup of both property files and updates only the old master URL.

```bash
test -f properties/server.properties && test -f properties/authservices.properties && (test -e properties/server.properties.beta1-http || cp properties/server.properties properties/server.properties.beta1-http) && (test -e properties/authservices.properties.beta1-http || cp properties/authservices.properties properties/authservices.properties.beta1-http) && sed -i 's|http://master-server-beanzmc\.duckdns\.org:8080/heartbeat|https://master-server-beanzmc.duckdns.org/heartbeat|g' properties/{server,authservices}.properties
```

Restart with `mono MCGalaxy.exe`. Your worlds, ranks, player data, and server settings stay in place. Do not launch two MCGalaxy instances on TCP 25565. To roll back, stop the server and restore the two backed-up property files (note that doing so also restores their settings as of backup time), then restart. The Beta 1 master remains on HTTP port 8080.


## Public source distribution

The runtime directory is a clean configuration template, not a used game server. Configure your own server name and administrative settings after building. Do not commit a used runtime or changed property files containing private settings. Keep the full source and license notices available to recipients of compiled distributions.

Keep the package directory structure intact when importing it into Git. The upstream workflows are retained under `source/.github/` for reference; do not move them to the repository root or use upstream release automation without review. The upstream release workflow fetches official binaries, not BEANZMC builds.
