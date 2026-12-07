# Changelog

This file records BEANZMC milestones. Upstream release histories remain in their original component trees.

## Beta 2 — HTTPS (December 6, 2026)

- Changed the GameCube client master-server endpoint to HTTPS.
- Changed MCGalaxy heartbeat and authentication service URLs to HTTPS.
- Preserved multi-server registration, public listing, existing account authentication and the standard TCP gameplay protocol.
- Deployed an independent HTTPS master service using Caddy and a publicly trusted Let's Encrypt certificate, with automatic certificate management and service startup configured. The private master implementation is not distributed here.
- Preserved the existing BearSSL implementation, DNS and controller fixes.
- Initial live deployment, compilation and physical GameCube connection succeeded according to maintainer testing. Host-side test harness results reported 49 successful checks; actual automatic certificate renewal and extended live multi-server validation remain outstanding.

### Public source packaging

- Removed obsolete upstream MCGalaxy release binaries and replaced sample credentials/tokens in a client source comment with placeholders during the prior sanitation pass.
- Retained required source, dependencies, scripts, runtime configuration templates and original licenses.
- Combined the sanitized client and server packages into one repository with a shared README, changelog and license index. No further component code or configuration changes were made.

## Beta 1 — Internet MultiServer

- Introduced independent online master-server access over HTTP, with account authentication and multiple game server registrations.
- Adapted the client and game server configuration to the independent network; enabled distinct public IPv4/port registrations without a shared heartbeat key.
- Validated initial online operation on real GameCube hardware.

## Earlier LAN and GameCube fork work

- Established the initial independent LAN multiplayer setup.
- Improved GameCube server-browser controller navigation and C-stick deadzone behavior.
- Added DHCP-provided IPv4 DNS resolution and the required DNS ABI check.
- Improved HTTPS callback/buffer error handling and texture-download diagnostics.
- Added stale analog-input handling for controller transfer interruptions.

The original GameCube fork documentation and upstream histories are preserved in the component source directories.
