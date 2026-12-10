# CC4GC

**Original, independently authored CC4GC contributions are licensed under the MIT License. All upstream-derived components retain their respective licenses, copyright notices, and distribution requirements. Modified MCGalaxy distributions remain subject to GPLv3.**

**Beta 2 — HTTPS | Nintendo GameCube multiplayer network**

CC4GC is an unofficial, independently maintained GameCube-focused multiplayer network based on ClassiCube and MCGalaxy. It is a technical and educational project focused on practical compatibility, reliability and systems integration. It is not affiliated with or endorsed by the upstream projects, Nintendo, Mojang or Microsoft.

## Account registration

Before playing online, [create a free CC4GC account](https://master-server-beanzmc.duckdns.org/register).

CC4GC uses a separate account system. Existing ClassiCube.net accounts will not work. **Do not reuse your ClassiCube.net password.**

## Repository structure

```text
client/       Modified ClassiCube GameCube client, dependencies and build script
server/       Modified MCGalaxy game server, dependencies and clean runtime template
LICENSES/     Copies of upstream licenses, credits and attribution
README.md     Project overview and instructions
CHANGELOG.md  CC4GC release history
```

The full upstream source trees are in `client/source/` and `server/source/`. Their package-level build scripts and original directory layouts are retained. The independently operated Python master server, deployment installer and account database are not part of this repository.

## Network

- Master server: https://master-server-beanzmc.duckdns.org/
- Account registration: https://master-server-beanzmc.duckdns.org/register
- Game server heartbeat and authentication service: `https://master-server-beanzmc.duckdns.org/heartbeat`

Client authentication, server discovery and game server heartbeats use HTTPS. Ordinary multiplayer gameplay retains the original unencrypted Minecraft Classic TCP protocol. Independent game servers may register with the master; the server list supports multiple active IPv4/port pairs. Use a CC4GC account, not your official ClassiCube credentials. Use a disposable, unique password during beta testing.

## Build the GameCube client

On Linux, use a compatible devkitPro environment with devkitPPC, libogc2, `libogc2-libdvm`, Make, Bash, Python 3 and GNU binutils (`readelf`). See [client instructions](client/README.md) and the [DNS ABI requirements](client/source/readme.md#required-dns-abi-compatibility-check).

From the repository root:

```bash
cd client
bash build.sh
```

The script checks the required DNS ABI before compiling. Do not bypass a failed check. The build produces `client/ClassiCube-gc.dol` and `client/ClassiCube-gc.elf`. Copy the DOL to your GameCube storage and launch with a compatible homebrew loader. Online play requires a compatible network adapter. Register an account using the link above, sign in and select a game server.

## Build and run the game server

On Linux, install a compatible Mono development/runtime toolchain (for example, `mono-complete` with xbuild, or a compatible msbuild). See [server instructions](server/README.md).

From the repository root:

```bash
cd server
bash build.sh
```

The wrapper builds the Release/x86 solution and copies the GUI, CLI and core assemblies into `server/runtime/`. The clean runtime template is already configured for the CC4GC HTTPS master server.

To launch the built server from the `server/` directory:

```bash
cd runtime
mono MCGalaxy.exe
```

For the command-line interface, use `mono MCGalaxyCLI.exe` instead. Configure your own server name and administrative settings. For public hosting, allow and, where necessary, forward the gameplay TCP port (25565 by default). Public listing and name verification are enabled in the supplied template. You do not need to install your own master server.

## Releases and development

This archive contains source, build scripts and required bundled dependencies, not newly compiled releases. The intended GitHub Releases downloads are the compiled GameCube DOL and a clean ready-to-run game-server package. Preserve the applicable licenses and notices with binaries; make the corresponding modified MCGalaxy source and build scripts available to recipients under GPLv3.

Beta 2 received successful initial real GameCube testing and live HTTPS deployment by the maintainer. Long-term stability, automatic certificate renewal and independently hosted multi-server operation still warrant live validation. The existing GameCube limitations, including large-map memory constraints, remain. Upstream external asset acquisition is unchanged; no claim of ownership of those assets is made.

Do not commit private credentials, used runtime data, worlds, logs, databases, TLS private keys or personal client settings. Review changes to the tracked runtime configuration files before committing. Upstream workflow files remain nested under the component source trees for reference; do not move them to the repository root without reviewing them.

## Credits and licensing

- [ClassiCube](https://github.com/ClassiCube/ClassiCube): UnknownShadow200 and the ClassiCube contributors.
- [MCGalaxy](https://github.com/ClassiCube/MCGalaxy): the MCGalaxy contributors and its MCForge/MCLawl heritage.
- GameCube fork and CC4GC maintenance: [nxs8739](https://github.com/nxs8739) (BEANZ), including issue identification, requirements, hardware testing, deployment and build validation.
- Modifications were developed with AI assistance (ChatGPT), including source analysis, patch implementation and test harnesses.

See [LICENSES/README.md](LICENSES/README.md) for the license index and original attribution. The components retain their respective upstream licenses; there is no blanket replacement license for the combined repository. See [CHANGELOG.md](CHANGELOG.md) for release history.
