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

- **Considered** — We could keep assignments on each student's Windows PC or store them on an Ubuntu server that the teacher can access.
- **Chose** — We will create one submission folder on Ubuntu for each of the 15 student PCs. The teacher will have access to all 15 folders.
- **Why** — Submitted work will remain on the server after Windows profiles are reset. The teacher can collect all assignments from one place without visiting each PC.
- **Cost** — We need to set up and test folder permissions. Before resetting a profile, the system must check that the server is reachable and the upload succeeded. If either check fails, the reset must wait to protect the local copy.

## 4. One staff ID on both nodes

- **Considered** — Two manual account setups or one PowerShell command that calls Bash over SSH.
- **Chose** — Start on the Windows guest, configure Ubuntu first, then use Windows LocalAccounts. Use the same prefixed ID and separate passwords.
- **Why** — One input reduces spelling errors. The scripts check for an existing managed account before creating it. Reusing an ID after a partial run lets the operator finish the missing steps.
- **Cost** — Requires an SSH login, sudo and a Windows administrator. The two operating systems keep separate credentials. A failed second step may leave the first account in place until a retry.

## 5. One inventory report

- **Considered** — Copy two separate reports by hand or collect both in one command.
- **Chose** — Use PowerShell to write one two-row CSV. Collect allocated hardware from VirtualBox for the equipment baseline. Use Windows CIM and Linux system tools when comparing what each running guest sees.
- **Why** — One set of columns and GiB units makes the machines comparable. Replacing the CSV after both records pass validation prevents duplicate rows on a rerun.
- **Cost** — VirtualBox reports configured OS profiles and allocated RAM. Confirm the installed versions and usable memory with the live collector, which needs SSH and Python 3 on Ubuntu. If a node is unavailable, the previous CSV can be stale.
