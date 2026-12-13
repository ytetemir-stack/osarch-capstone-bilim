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

- **Checked so far:** We ran Windows 11 (`10.0.2.4`) and Ubuntu Server (`10.0.2.3`) on one computer in VirtualBox. Both VMs received their addresses through DHCP on the same NAT Network (`10.0.2.0/24`). The first ping from Ubuntu to Windows timed out. We allowed incoming ICMPv4 echo requests from Ubuntu in Windows Firewall. After that change, both VMs received four replies to four requests (0% packet loss).
- **Still to check in class:** The VMs only show that the two systems can talk to each other, so the real classroom setup is still untested. On the school PCs we need to check that student and guest logins start with a clean Windows profile after a reset. We also need to check that students can upload their work to the Ubuntu server. If an upload fails, the reset must wait so nobody loses their files. Finally, we need to check that the work is still on Ubuntu after the reset and that the teacher PC can collect it.

## Milestone 1 contributions

Temirlan Yermukhan explained the three design choices in his own words, ran both ping tests and captured the screenshots. Daiana Imanbayeva revised the milestone summary to separate completed tests from planned checks. Tamerlan Issayev compared both screenshots with the results table and documented what the tests show.

## AI use

ChatGPT helped turn Temirlan's explanations into English documentation.

| File | Tool | Use |
| --- | --- | --- |
| `README.md` | ChatGPT | Structured the README, drafted the overview and suggested roles. |
| `README.md` | Claude | Checked the Milestone 1 text against the brief and shortened it. |
| `docs/architecture.md` | ChatGPT | Drew the network diagram and drafted the workflow. |
| `docs/decisions.md` | ChatGPT | Outlined alternatives and helped explain trade-offs. |
| `evidence/README.md` | ChatGPT | Suggested commands, ran an initial Ubuntu ping and summarized results. |
| `evidence/README.md` | Claude | Compared the screenshots with the table, drafted Tamerlan's verification note, explained the limits of ping, and corrected and translated his answers. |
