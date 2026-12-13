# Architecture decisions

## 1. Shared network for the two lab guests

- **Considered** — Per-VM NAT, a host-only network, or a shared NAT Network.
- **Chose** — Reuse the existing VirtualBox NAT Network `NatNetwork` on `10.0.2.0/24`.
- **Why** — Ubuntu and Windows share one private subnet for direct guest-to-guest checks and can download OS updates through the NAT gateway. Host-only would require another adapter or a gateway for updates.
- **Cost** — No extra equipment. A rebuild needs the named NAT Network and both guest adapters attached to it.

## 2. Address assignment for Milestone 1

- **Considered** — Static addresses in both guests or the current VirtualBox DHCP service.
- **Chose** — Use DHCP for the connectivity milestone and record the observed addresses.
- **Why** — Both guests already obtain leases on the shared network. This gives us a working address plan without editing guest network configuration or risking a duplicate address.
- **Cost** — Leases may change. Recheck both addresses before the demo. The file collection service will need a stable server address or hostname before clients are configured.

## 3. Keep submissions available after a classroom reset

- **Considered** — Collect work from each PC before cleanup, or collect centrally from per-station folders on the Ubuntu server.
- **Proposed choice** — Students save work to server folders scoped to their station. The teacher has access to every submission folder. The reset clears local profiles after the submission window.
- **Why** — A classroom reset can erase saved work. Central storage gives the teacher one place to collect files and keeps them available after the reset or if a workstation fails. An explicit submission step makes it clear which work will survive the reset.
- **Cost** — Requires configuring and testing folder permissions and server availability. The reset procedure must account for a failed submission so local work can be recovered before cleanup.
