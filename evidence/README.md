# Milestone 1 connectivity

Both VMs are attached to VirtualBox `NatNetwork` (`10.0.2.0/24`). The addresses below were observed on 13 December 2026. If a DHCP lease changes, substitute the currently assigned address.

| Direction | Run inside | Command | Result |
| --- | --- | --- | --- |
| Windows → Ubuntu | `win11` | `ping 10.0.2.3` | [4 replies, 0% loss](windows-to-ubuntu.png) |
| Ubuntu → Windows | `ubuntu-server` | `ping -n -c 4 -W 2 10.0.2.4` | [4 replies, 0% loss](ubuntu-to-windows.txt) |

We tested both directions because a PC can receive replies to its own ping while blocking requests from the other PC. The first ping from Ubuntu timed out. We allowed incoming ICMPv4 echo requests from `10.0.2.3` in Windows Firewall and repeated the test. Windows answered all four requests. If Ubuntu changes address, check the rule's source address as well.
