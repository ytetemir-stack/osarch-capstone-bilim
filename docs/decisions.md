# Architecture decisions

## 1. Shared network for the two lab guests

- **Considered** — Per-VM NAT, a host-only network, or a shared NAT Network.
- **Chose** — Reuse the existing VirtualBox NAT Network `NatNetwork` on `10.0.2.0/24`.
- **Why** — We wanted the two VMs on our computer to talk to each other and download updates. With ordinary per-VM NAT, the guests are isolated from each other by default. A host-only network would need an extra connection for updates.
- **Cost** — No extra equipment. A rebuild needs the named NAT Network and both guest adapters attached to it.

## 2. Address assignment for Milestone 1

- **Considered** — Static addresses in both guests or the current VirtualBox DHCP service.
- **Chose** — Use DHCP for the connectivity milestone and record the observed addresses.
- **Why** — DHCP assigns the addresses automatically, saving us the work of configuring each VM by hand.
- **Cost** — An address can change. If the student PCs keep sending files to an old address, submissions can fail. We plan to give Ubuntu a fixed address before setting up file collection.

## 3. Keep submissions available after a classroom reset

- **Considered** — Collect work from each PC before cleanup, or collect centrally from per-station folders on the Ubuntu server.
- **Chose** — Plan for one submission folder per student PC on Ubuntu, with teacher access to all 15 folders.
- **Why** — Resetting a Windows profile can erase a project saved on the desktop. Submitting it to Ubuntu first keeps the work available after the reset and lets the teacher collect it from one place.
- **Cost** — Requires configuring and testing folder permissions and server availability. The reset procedure must account for a failed submission so local work can be recovered before cleanup.
