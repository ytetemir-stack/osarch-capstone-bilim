# Architecture

## Milestone 1 lab

```mermaid
flowchart LR
  subgraph lab["VirtualBox NAT Network: NatNetwork (10.0.2.0/24)"]
    win["win11<br/>Windows 11 classroom workstation<br/>10.0.2.4"]
    linux["ubuntu-server<br/>Ubuntu Server / tima<br/>10.0.2.3"]
    gateway["NAT gateway<br/>10.0.2.1"]
    win <-->|"ICMP echo in both directions"| linux
    win --- gateway
    linux --- gateway
  end
  gateway --> updates["Internet for updates"]
```

| Virtual machine | Guest OS | Lab role | IPv4 at the time of the check |
| --- | --- | --- | --- |
| `win11` | Windows 11 | One representative classroom workstation | `10.0.2.4/24` |
| `ubuntu-server` | Ubuntu Server 26.04.1 LTS | Host for the planned classroom submission folders | `10.0.2.3/24` |

We connected both VMs on one computer to a VirtualBox NAT Network called `NatNetwork`. VirtualBox assigns their IP addresses automatically through DHCP. Windows and Ubuntu exchange data directly within the `10.0.2.0/24` subnet. They use the NAT gateway at `10.0.2.1` to reach the Internet for updates.

We [tested local connectivity with ping in both directions](../evidence/README.md). We also checked Internet access on each VM separately.

## Planned classroom workflow

The Windows VM represents one of the 15 student PCs. Ubuntu will store submissions. The teacher will use a separate PC to collect them.

1. Students and guests will use standard Windows accounts to limit changes to system settings.
2. Students will create their projects on Windows and submit them to their assigned folders on Ubuntu.
3. At the end of the lesson, the reset process will check that submissions succeeded before clearing local profiles. A failed transfer must pause cleanup on the affected PC.
4. The next group will start with clean profiles. The teacher will still be able to open the previous group's work on Ubuntu.

Later testing must demonstrate both clean student and guest sign-ins after the reset and continued teacher access to the previous lesson's submissions.
