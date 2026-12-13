# Milestone 1 connectivity

Both VMs are attached to VirtualBox `NatNetwork` (`10.0.2.0/24`). The addresses below were observed on 13 December 2026. If a DHCP lease changes, substitute the currently assigned address.

| Direction | Run inside | Command | Result |
| --- | --- | --- | --- |
| Windows → Ubuntu | `win11` | `ping 10.0.2.3` | [4 replies, 0% loss](windows-to-ubuntu.png) |
| Ubuntu → Windows | `ubuntu-server` | `ping -n -c 4 -W 2 10.0.2.4` | [4 replies, 0% loss](ubuntu-to-windows.txt) |

The first Ubuntu test timed out. After adding a Windows Firewall rule allowing inbound ICMPv4 echo requests from `10.0.2.3`, the same test received all four replies. If Ubuntu changes address, check the rule's source address as well.
