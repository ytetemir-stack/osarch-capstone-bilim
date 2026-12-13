# Milestone 1 connectivity

Both VMs are attached to VirtualBox `NatNetwork` (`10.0.2.0/24`). The addresses below were observed on 13 December 2026. If a DHCP lease changes, substitute the currently assigned address.

| Direction | Run inside | Command | Result |
| --- | --- | --- | --- |
| Windows → Ubuntu | `win11` | `ping -n 4 10.0.2.3` | Pending guest test |
| Ubuntu → Windows | `ubuntu-server` | `ping -n -c 4 -W 2 10.0.2.4` | 4 sent, 0 received on the initial test. Ubuntu resolved the Windows adapter on the local subnet. Successful retest pending. |

Use the packet summary from each guest to verify that it received replies. Save the terminal output or a screenshot here for each successful direction.
