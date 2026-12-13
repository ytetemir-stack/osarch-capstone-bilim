# Bilim Coding School

IFT 103 Operating System Architecture · Variant 5 · Milestone 1

Team **bilim**

Bilim Coding School has 15 computers for students and a separate computer for the teacher. Two people work in the school office. Students can change the desktop wallpaper, modify system settings or install games. Games from untrusted sources may contain malware.

Our goal is to give students a clean Windows setup at the start of every lesson and offer the same setup to visitors on open days. At the end of each lesson, students will submit their work to the Ubuntu server, where the teacher can collect it. Once they confirm the upload, students will restart their PCs. We plan to configure Windows to restore the original classroom settings on restart.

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

We set up two virtual machines in VirtualBox on one physical computer, one running Ubuntu Server and the other running Windows 11. This let us test the network without buying extra hardware. We connected the two machines to the same NAT Network and ran ping in both directions. Each machine sent four requests and received four replies, with 0% packet loss.

Next, we plan to test how students submit files to Ubuntu and verify that their work remains available after the Windows profile resets.

## AI use

Temirlan explained the three design choices in his own words and ran both ping tests shown in the screenshots. ChatGPT helped turn his explanations into English documentation.

| File | Tool | Use |
| --- | --- | --- |
| `README.md` | ChatGPT | Structured the README, drafted the overview and suggested roles. |
| `docs/architecture.md` | ChatGPT | Drew the network diagram and drafted the workflow. |
| `docs/decisions.md` | ChatGPT | Outlined alternatives and helped explain trade-offs. |
| `evidence/README.md` | ChatGPT | Suggested commands, ran an initial Ubuntu ping and summarized results. |
| `evidence/README.md` | Claude | Compared the screenshots with the table, drafted Tamerlan's verification note, explained the limits of ping, and corrected and translated his answers. |
