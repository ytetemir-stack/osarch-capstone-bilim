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

Both virtual machines use the existing VirtualBox `NatNetwork` and receive addresses through its DHCP server. The shared subnet lets the two guests reach each other directly and provides outbound access for updates. Check the current leases before repeating the tests. See [connectivity evidence](../evidence/README.md) for the actual results.

## Planned classroom workflow

The lab models one of the school's 15 student PCs. In the classroom, the teacher uses a separate Windows PC and the office staff are outside the classroom workflow.

1. During a lesson, student and guest accounts run with standard-user permissions on the Windows PCs.
2. Before cleanup, students save work to their assigned folders on the Ubuntu server. The teacher collects work from those folders using a separate teacher account. Guests use a clean local workspace.
3. A controlled end-of-lesson action clears disposable profiles. If a machine-wide change or failure leaves a workstation out of baseline, restore the managed workstation image.
4. The next class signs in to clean profiles. Submitted files remain on the server.

Later testing must demonstrate both clean student and guest sign-ins after the reset and continued teacher access to the previous lesson's submissions.
