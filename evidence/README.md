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
