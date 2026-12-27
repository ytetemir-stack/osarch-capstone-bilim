# Milestone 1 connectivity

On 13 December 2026, we tested two VMs on the same VirtualBox NAT Network, `NatNetwork` (`10.0.2.0/24`). Windows 11 used `10.0.2.4` and Ubuntu Server used `10.0.2.3`.

We ran ping in both directions to check that each VM could reach the other. At first, requests from Ubuntu timed out. We added a Windows Firewall rule allowing incoming ICMPv4 echo requests from Ubuntu's address (`10.0.2.3`). After that change, each VM received four replies to four requests, with 0% packet loss.

Temirlan Yermukhan ran both ping tests shown below and captured the screenshots.

| Direction | Run inside | Command | Result |
| --- | --- | --- | --- |
| Windows → Ubuntu | `win11` | `ping 10.0.2.3` | [4 replies, 0% loss](windows-to-ubuntu.png) |
| Ubuntu → Windows | `ubuntu-server` | `ping -c 4 10.0.2.4` | [4 replies, 0% loss](ubuntu-to-windows.png) |

**Screenshot verification (Tamerlan Issayev):** I checked both screenshots against the table. In the Windows screenshot, I compared the statistics line `Packets: Sent = 4, Received = 4, Lost = 0 (0% loss)`. In the Ubuntu screenshot, I compared the line `4 packets transmitted, 4 received, 0% packet loss`. I also checked the commands, destination addresses and individual replies. Both results match the table, and I found no discrepancies.

**Why test both directions:** A ping from Windows to Ubuntu shows that Windows can reach Ubuntu and get replies. It does not show whether Windows will accept requests started by Ubuntu. Testing both directions gives a better check of the connection.

**What ping does not prove:** A successful ping does not mean that files can be sent. It shows that the computers can communicate over the network, but file transfer needs additional setup. We should try sending a small file to check that it works in practice.

Before repeating the tests, check both DHCP addresses. If Ubuntu's address changes, also check the source address in the Windows Firewall rule.

# Milestone 2 onboarding and live inventory

Recorded on 27 December 2026. The clock in the `win11` VM showed the evening of 26 December. The commands ran inside `win11` in Windows PowerShell 5.1.

| Check | Command | Result |
| --- | --- | --- |
| Repeat run for `demo02` | `.\scripts\powershell\Test-BilimEmployee.ps1 -StaffId demo02 -Ubuntu tima@10.0.2.3` | [PASS](test-demo02-pass.png) |
| Live inventory | `.\scripts\powershell\Get-BilimInventory.ps1 -Ubuntu tima@10.0.2.3 -OutputPath .\evidence\inventory-live.csv` | [Two rows, one per VM](inventory-live.csv) |

**Repeat run:** `bilim-demo02` already existed when this test ran. The test called the onboarding script twice. The Windows SID (ending in `-1003`) and the Ubuntu UID (`1001`) stayed the same. The screenshot also shows the `bilim-staff` group, mode `700` on `/home/bilim-demo02` and the permissions on `C:\BilimStaff\bilim-demo02`.

**Live inventory compared with [the VirtualBox settings](inventory.csv):**

| VM | RAM, live / allocated (GiB) | Disk, live / allocated (GiB) |
| --- | --- | --- |
| `win11` | 7.98 / 8 | 64.99 / 65 |
| `ubuntu-server` | 1.6 / 2 | 28.0 / 28 |

The live report shows the memory visible to each OS, which is lower than the memory allocated in VirtualBox.

**AI use:** Claude started the `demo02` test in the VM, copied the live CSV to this repository, checked that its SHA-256 hash matched the original and drafted this section. A team member entered the passwords and took the screenshot. The live inventory was collected by a team member before that.

## Milestone 2 access check

Temirlan Yermukhan ran the commands in the VMs. Claude (an AI tool) reviewed the screenshots at Tamerlan Issayev's request on 27 December 2026.

| Check as `bilim-demo02` | Expected | Result | Evidence |
| --- | --- | --- | --- |
| Create a file in its own Windows folder | Allowed | Allowed: `access-check.txt` (4 bytes) is listed | [Windows](m2-windows-access-check.png) |
| Open the Windows folder of `bilim-demo03` | Access denied | Access to the path is denied | [Windows](m2-windows-access-check.png) |
| List `/home/bilim-demo03` on Ubuntu | Permission denied | Permission denied | [Ubuntu](m2-ubuntu-access-check.png) |

The [onboarding screenshot](m2-onboarding-demo03.png) shows that `bilim-demo03` was created as a separate employee: Ubuntu UID `1002` in the `bilim-staff` group with home mode `700`, and an enabled Windows account with a SID ending in `-1004` and Modify access to its own folder.

These checks show that `bilim-demo02` could use its own Windows folder, could not open the Windows folder of `bilim-demo03`, and could not list its home folder on Ubuntu. They do not show the reverse direction (`demo03` opening the `demo02` folders), and they do not cover writing to another user's folder or what an administrator can access.

The memory and disk table above matches `inventory.csv` and `inventory-live.csv`.
