# Bilim Coding School

IFT 103 Operating System Architecture · Variant 5 · Milestones 1 and 2

Team **bilim**

Bilim Coding School has 15 computers for students and a separate computer for the teacher. Two people work in the school office. Students can change the desktop wallpaper, modify system settings or install games. Games from untrusted sources may contain malware.

Our goal is to give students a clean Windows setup at the start of every lesson and offer the same setup to visitors on open days. At the end of each lesson, students will submit their work to the Ubuntu server, where the teacher can collect it. Once they confirm the upload, students will restart their PCs. We plan to configure Windows to restore the original classroom settings on restart.

## Team

| Member | Planned responsibilities |
| --- | --- |
| Temirlan Yermukhan | Design the network and configure Windows and Ubuntu. Set up submission folders and access rights. Write the Bash and PowerShell scripts for account creation, inventory and scheduled profile resets. |
| Daiana Imanbayeva | Compare hardware prices in Kazakhstan, document the recommended equipment and prepare the step-by-step setup guide. |
| Tamerlan Issayev | Test student and guest sign-ins, profile resets and teacher access to submissions. Save screenshots and document fixes in three runbooks. |

## Milestone 2 · 27 December 2026

The [inventory CSV](evidence/inventory.csv) lists both virtual machines using their VirtualBox settings. The live employee test for `demo02` passed on 27 December, and the [live inventory](evidence/inventory-live.csv) covers both VMs. See the [evidence](evidence/README.md). The [access checks](evidence/README.md#milestone-2-access-check) cover both systems. The equipment estimate totals 8 896 207 KZT. See the [build log](BUILD-LOG.md), [hardware standard](docs/hardware-standard.md) and [design choices](docs/decisions.md).

### Run from the Windows 11 guest

Use an administrator account in the **win11 VM**. Open 64-bit Windows PowerShell 5.1 in the extracted repository root. Check the current Ubuntu address with `ip -br -4 addr` on Ubuntu. Both guests must use the same NAT Network. The example uses the Ubuntu administrator `tima` with SSH access and sudo privileges. The guest connects to Ubuntu directly on port 22. Replace the address below if its lease has changed.

If PowerShell reports that running scripts is disabled on this system, run this command first. It allows scripts only in the current window, so close the window when you finish.

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

```powershell
$server = 'tima@10.0.2.3'
Get-Command ssh.exe, scp.exe
ssh $server hostname
```

On first connection, compare the SSH host key fingerprint with the corresponding public key on Ubuntu (for example, `ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub`). If the guest lacks SSH access, configure it before running the demo. The host's existing SSH key and localhost port forwarding belong to the host.

### Create one employee on both nodes

```powershell
.\scripts\powershell\New-BilimEmployee.ps1 -StaffId demo01 -Ubuntu $server
```

Choose a fresh lab ID of 2–13 lowercase letters or digits starting with a letter. PowerShell copies the Bash script to Ubuntu with SCP, runs it via SSH, then creates the Windows account. Enter SSH and sudo credentials when prompted. Set separate initial passwords for the employee on each OS. Do not put passwords in commands, files or screenshots.

Run the same command twice. The second run may prompt for administrator authentication again. The employee passwords, account IDs and existing files should be preserved. If one side fails, resolve the reported issue and rerun the same ID. A completed Ubuntu account can be reused if the Windows stage failed.

Windows waits up to five minutes for the machine-wide onboarding mutex before checking users and the shared group. Ubuntu uses `flock` independently. Only a newly created Ubuntu account gets a password prompt. An existing account must have password status `P`. A locked (`L`), passwordless (`NP`) or unexpected status stops onboarding before the Windows changes. If initial password setup was interrupted, have an administrator review the account before retrying.

If Ubuntu cannot remove the uploaded script, SSH prints a warning naming the file and returns the original onboarding status. Check the named file in the SSH user's home directory and remove it after confirming it belongs to that run.

| Node | Expected account | Staff group | Private folder |
| --- | --- | --- | --- |
| Ubuntu | `bilim-demo01` | `bilim-staff` | `/home/bilim-demo01` (0700) |
| Windows | `bilim-demo01` | `Bilim-Staff` | `C:\BilimStaff\bilim-demo01` (employee, administrators and SYSTEM) |

PowerShell uses the Windows LocalAccounts module and NTFS permissions. Bash uses Ubuntu's local account tools and file modes. Both accounts are ordinary staff accounts. Classroom reset and submission collection are separate work.

### Verify the repeat run in one command

For a live demonstration, choose an unused ID and run this test once. It creates the lab accounts and keeps them for inspection.

```powershell
.\scripts\powershell\Test-BilimEmployee.ps1 -StaffId demo04 -Ubuntu $server
```

The test calls the onboarding script twice. It compares the Windows SID and Linux UID, checks both staff groups and folder permissions, and verifies that a temporary Windows file survives. It removes its own test file. Record both rows and the final PASS line for the build log only after the checks succeed.

### Collect one CSV

From the **physical Windows host** with VirtualBox installed, run this command from the repository root to reproduce the committed report. Both VMs can be powered off.

```powershell
.\scripts\powershell\Get-BilimInventory.ps1 -FromVirtualBox -OutputPath .\evidence\inventory.csv
```

This mode reports the configured OS profile, vCPU count, allocated RAM and total virtual disk capacity. Windows has 64 + 1 GiB and Ubuntu has 25 + 1 + 1 + 1 GiB. The collector skips optical media and counts each attached disk once, including when a snapshot is active.

From **inside win11**, use the following commands to collect live OS information for comparison. This writes a separate report.

The numeric `vCPU` column reports the configured count in VirtualBox mode and the online logical processors in guest mode. The CPU model name may refer to the physical host. The saved live CSV predates this column. Regenerate it inside win11 with both VMs running before comparing counts.

```powershell
.\scripts\powershell\Get-BilimInventory.ps1 -Ubuntu $server -OutputPath .\evidence\inventory-live.csv
Import-Csv .\evidence\inventory-live.csv | Format-Table -AutoSize
```

PowerShell reads Windows CIM data and runs the Bash collector on Ubuntu over SSH. Bash queries Linux tools and uses Python 3 to encode one JSON record. PowerShell writes both rows to one UTF-8 CSV. RAM means memory visible to the OS. Disk means total capacity of attached disks, including the extra lab disks. Both use GiB. Run again and confirm exactly two rows, one for each VM. Review the file before committing it.

## Milestone 1

- [Lab architecture and planned classroom workflow](docs/architecture.md)
- [Architecture decisions](docs/decisions.md)
- [Connectivity checks and evidence](evidence/README.md)

- **Checked so far:** We ran Windows 11 (`10.0.2.4`) and Ubuntu Server (`10.0.2.3`) on one computer in VirtualBox. Both VMs received their addresses through DHCP on the same NAT Network (`10.0.2.0/24`). The first ping from Ubuntu to Windows timed out. We allowed incoming ICMPv4 echo requests from Ubuntu in Windows Firewall. After that change, both VMs received four replies to four requests (0% packet loss).
- **Still to check in class:** The VMs only show that the two systems can talk to each other, so the real classroom setup is still untested. On the school PCs we need to check that student and guest logins start with a clean Windows profile after a reset. We also need to check that students can upload their work to the Ubuntu server. If an upload fails, the reset must wait so nobody loses their files. Finally, we need to check that the work is still on Ubuntu after the reset and that the teacher PC can collect it.

## Milestone 1 contributions

Temirlan Yermukhan explained the three design choices in his own words, ran both ping tests and captured the screenshots. Daiana Imanbayeva revised the milestone summary to separate completed tests from planned checks. Tamerlan Issayev compared both screenshots with the results table and documented what the tests show.

## AI use

| File | Tool | Use |
| --- | --- | --- |
| `README.md` | ChatGPT, Codex, Claude | Drafted the overview, roles and demo steps, edited the English and summarized equipment costs. |
| `docs/architecture.md` | ChatGPT | Drew the diagram and drafted the classroom workflow from Temirlan's description. |
| `docs/decisions.md` | ChatGPT, Codex | Developed trade-offs from the team's explanations and drafted the onboarding and inventory decisions. |
| `docs/hardware-standard.md` | Claude, Codex | Drafted and merged specifications, checked prices, calculated totals and storage, and edited Temirlan's workstation and server explanations in English. Daiana reviewed the draft and links. |
| `scripts/powershell/New-BilimEmployee.ps1` | Codex | Implemented the SSH workflow, Windows accounts, permissions, mutex and cleanup warning. |
| `scripts/bash/new-employee.sh` | Codex, Claude | Codex drafted onboarding and implemented the password status checks. Claude tested creation, retries and rejection of unrelated accounts. |
| `scripts/powershell/Test-BilimEmployee.ps1` | Codex, Claude | Codex wrote and simulated repeat and permission checks. Claude started the original demo02 test in the VM. |
| `scripts/powershell/Get-BilimInventory.ps1` | Codex | Implemented both collection modes, added vCPU counts and tested repeat CSV writes. |
| `scripts/bash/inventory.sh` | Codex, Claude | Codex wrote and ran the collector including the online processor count. Claude checked the original JSON output separately. |
| `evidence/inventory.csv` | Codex | Collected the two VirtualBox configurations and checked repeat results. |
| `evidence/inventory-live.csv` | Claude | Copied the team's live report and verified the file hash. |
| `evidence/README.md` | ChatGPT, Claude | ChatGPT suggested commands and ran an initial ping. Claude checked screenshots and CSVs, edited the ping review and wrote the access findings. |
| `BUILD-LOG.md` | Codex, Claude | Summarized commits, lab results, equipment estimates and test limitations. |
