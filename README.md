# Bilim Coding School

IFT 103 Operating System Architecture · Variant 5 · Milestone 1

Team **bilim**

Bilim Coding School has 15 student PCs in one classroom, one teacher PC, and two office staff. Students and open-day guests need accounts that reset after each lesson. The teacher needs to collect work from every student PC before a reset.

## Team

| Member | Proposed responsibility |
| --- | --- |
| Daiana Imanbayeva | Classroom account requirements, reset workflow, and documentation |
| Tamerlan Issayev | Windows workstation baseline, student and guest profiles, and Windows testing |
| Temirlan Yermukhan | Ubuntu server, lab network, and connectivity evidence |

## Milestone 1

- [Lab architecture and planned classroom workflow](docs/architecture.md)
- [Architecture decisions](docs/decisions.md)
- [Connectivity checks and evidence](evidence/README.md)

The lab uses two VirtualBox guests on the same NAT Network. Milestone 1 covers the network and its verification. Account reset and file collection are planned for later implementation.

## AI use

| File | Tool | Use |
| --- | --- | --- |
| `README.md` | ChatGPT | Drafted the overview and proposed a team split for review. |
| `docs/architecture.md` | ChatGPT | Drafted the diagram from inspected VirtualBox settings and the course brief. |
| `docs/decisions.md` | ChatGPT | Drafted options and trade-offs for the team to review. |
| `evidence/README.md` | ChatGPT | Documented the test commands, firewall change and results. |
| `evidence/windows-to-ubuntu.png` | ChatGPT | Suggested the firewall and ping commands. The student ran them and provided the original screenshot. |
| `evidence/ubuntu-to-windows.txt` | ChatGPT | Ran hostname, IP address and ping checks over SSH on the team's Ubuntu VM and saved the output. |
