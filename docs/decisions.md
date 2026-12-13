# Architecture decisions

## 1. Shared network for the two lab guests

- **Considered** — We compared ordinary NAT, Host-only and NAT Network in VirtualBox.
- **Chose** — We used the existing NAT Network called `NatNetwork` (`10.0.2.0/24`).
- **Why** — Windows and Ubuntu can communicate on their own private subnet and use the NAT gateway to download updates. Ordinary NAT isolates the two VMs from each other by default. Host-only lets them communicate but provides no Internet access on its own.
- **Cost** — We spent 0 KZT on extra equipment. Setting up the lab takes time to connect both virtual adapters to the same network and check that each VM can reach the other.

## 2. Address assignment for Milestone 1

- **Considered** — We could set static IP addresses manually on both VMs or let VirtualBox assign them through DHCP.
- **Chose** — We use DHCP for both Windows and Ubuntu during development.
- **Why** — We run both VMs on one team member's personal computer. DHCP simplifies the lab setup because VirtualBox assigns each VM an IP address automatically.
- **Cost** — A DHCP address can change. If Ubuntu's address changes, student PCs using the old address may fail to upload assignments. We plan to give Ubuntu a fixed IP address before setting up file collection.

## 3. Keep submissions available after a classroom reset

- **Considered** — Collect work from each PC before cleanup, or collect centrally from per-station folders on the Ubuntu server.
- **Chose** — Plan for one submission folder per student PC on Ubuntu, with teacher access to all 15 folders.
- **Why** — Resetting a Windows profile can erase a project saved on the desktop. Submitting it to Ubuntu first keeps the work available after the reset and lets the teacher collect it from one place.
- **Cost** — Requires configuring and testing folder permissions and server availability. The reset procedure must account for a failed submission so local work can be recovered before cleanup.
