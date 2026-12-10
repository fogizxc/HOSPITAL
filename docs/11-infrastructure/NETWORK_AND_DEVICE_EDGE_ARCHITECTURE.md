# Network and Device Edge Architecture

## Scope
Covers fingerprint terminals, printers, scanners and optional diagnostic equipment that may exist on a branch LAN.

## Principles
- Do not expose LAN devices directly to public internet by default.
- Use vendor-supported secure protocol or a managed local gateway/agent.
- Outbound-only secure connection is preferred where practical.
- Authenticate each device/agent; use unique credentials and rotation.
- Site gateway has narrow permissions and only required network access.
- Local queue/buffer is encrypted where supported and has bounded retention.
- Agent updates are signed, versioned and rollback-capable.
- Gateway health and last sync visible to central operations.

## Branch connectivity
Define internet failure behavior, DNS/time synchronization, proxy/firewall ports, network segmentation, device LAN address management and support access. Do not assume all terminals have public API.

## Device onboarding
Record physical location, serial, network path, vendor version, owner, test evidence, maintenance and decommission date. Unknown devices cannot submit events.

## Security
Protect device credentials; do not let one tenant's gateway submit for another; prevent replay; minimize data at edge; remote support is audited and time-limited.

## Open decisions
Whether local gateway is needed for initial selected fingerprint model; supported OS/hardware; network ports; offline buffer size; remote update and support method.
