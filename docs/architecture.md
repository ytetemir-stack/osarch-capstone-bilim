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

The [two ping screenshots](../evidence/README.md) document local connectivity between the VMs. The Internet connection shown in the diagram is the intended route for updates.

## Planned classroom workflow

The Windows VM represents one of the 15 student PCs. Ubuntu will store submissions. The teacher will use a separate PC to collect them.

1. At the start of each lesson, students will sign in to Windows with standard accounts. These accounts limit which system settings students can change. Open-day guests will have the same restrictions.
2. Students will complete their assignments on Windows and upload them to their assigned folders on the Ubuntu server.
3. Before resetting a Windows profile, the system will check that the upload succeeded. If it failed, the reset will pause on that PC to protect the student's local copy.
4. After a successful upload, students will restart their PCs. The next group will sign in to clean profiles, and the teacher will still have access to the previous group's work on Ubuntu.

Later testing must demonstrate both clean student and guest sign-ins after the reset and continued teacher access to the previous lesson's submissions.
