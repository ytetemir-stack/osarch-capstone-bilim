# Bilim Coding School

IFT 103 Operating System Architecture · Variant 5 · Milestone 1

Team **bilim**

Bilim Coding School has 15 student PCs in one classroom, one teacher PC and two office staff. Students sometimes install games or change settings, so the next group may start a lesson with a PC that behaves differently.

Our goal is to give students and open-day guests a clean Windows profile for each lesson. Students will submit their work to Ubuntu before the reset so the teacher can collect it from one place.

## Team

| Member | Planned responsibilities |
| --- | --- |
| Temirlan Yermukhan | Design the network and configure Windows and Ubuntu. Set up submission folders and access rights. Write the Bash and PowerShell scripts for account creation, inventory and scheduled profile resets. |
| Daiana Imanbayeva | Compare hardware prices in Kazakhstan, document the recommended equipment and prepare the step-by-step setup guide. |
| Tamerlan Issayev | Test student and guest sign-ins, profile resets and teacher access to submissions. Save screenshots and document fixes in three runbooks. |

## Milestone 1

- [Lab architecture and planned classroom workflow](docs/architecture.md)
- [Architecture decisions](docs/decisions.md)
- [Connectivity checks and evidence](evidence/README.md)

We tested the network in VirtualBox so we could use one computer without buying classroom hardware. Windows and Ubuntu each received four replies to four ping requests. Profile reset and file collection are the next features to build and test.

## AI use

| File | Tool | Use |
| --- | --- | --- |
| `README.md` | ChatGPT | Drafted the English overview and suggested team roles. |
| `docs/architecture.md` | ChatGPT | Drew the network diagram and translated the VM roles. |
| `docs/decisions.md` | ChatGPT | Expanded student answers into English and added trade-offs. |
| `evidence/README.md` | ChatGPT | Summarized ping results and the firewall fix. |
| `evidence/windows-to-ubuntu.png` | ChatGPT | Suggested commands. The student ran them and took the screenshot. |
| `evidence/ubuntu-to-windows.png` | ChatGPT | Suggested SSH and ping commands. The student ran them and took the screenshot. |
