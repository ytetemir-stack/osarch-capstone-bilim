# Bilim Coding School

IFT 103 Operating System Architecture · Variant 5 · Milestone 1

Team **bilim**

Bilim Coding School has 15 student PCs in one classroom, one teacher PC and two office staff. Students sometimes install games or change settings, so the next group may start a lesson with a PC that behaves differently.

Our goal is to give students and open-day guests a clean Windows profile for each lesson. Students will submit their work to Ubuntu before the reset so the teacher can collect it from one place.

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

We tested the network in VirtualBox so we could use one computer without buying classroom hardware. Windows and Ubuntu each received four replies to four ping requests. Profile reset and file collection are the next features to build and test.

## AI use

| File | Tool | Use |
| --- | --- | --- |
| `README.md` | ChatGPT | Drafted the overview, proposed roles and adapted the student's Russian explanation of the classroom problem into English. |
| `docs/architecture.md` | ChatGPT | Drew the diagram from VirtualBox settings and edited the student's explanation of the VM roles into English. |
| `docs/decisions.md` | ChatGPT | Drafted alternatives, asked the student to explain the choices in Russian and expanded the answers into English with technical corrections and trade-offs. |
| `evidence/README.md` | ChatGPT | Summarized the student's explanation of ping and the firewall fix alongside both test results. |
| `evidence/windows-to-ubuntu.png` | ChatGPT | Suggested the firewall and ping commands. The student ran them and provided the original screenshot. |
| `evidence/ubuntu-to-windows.txt` | ChatGPT | Ran hostname, IP address and ping checks over SSH on the team's Ubuntu VM and saved the output. |
