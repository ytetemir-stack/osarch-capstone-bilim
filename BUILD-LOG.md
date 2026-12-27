# Bilim Coding School build log

The entries describe completed work. Planned assignments are listed in the README.

| Week | Date | Member | Work and evidence | Reference |
| --- | --- | --- | --- | --- |
| 10 | 2026-12-13 | Temirlan Yermukhan | Documented the VM network and design choices, ran the two ping checks and captured the screenshots. | `b5c57cf`, `43db7e7`, `a951892` |
| 10 | 2026-12-13 | Tamerlan Issayev | Compared screenshots with the connectivity table and explained what ping verifies. | `c653235`, `01eabf7` |
| 10 | 2026-12-13 | Daiana Imanbayeva | Separated completed connectivity checks from future classroom tests. | `1e78b22` |
| 11 | 2026-12-15 | Temirlan Yermukhan with ChatGPT | Prepared the M2 technical draft with AI assistance. ChatGPT ran the preliminary checks described below. | `56fe637` |
| 11 | 2026-12-15 | Temirlan Yermukhan with ChatGPT | Added an automated repeat-run check and collected the two VM configurations with PowerShell 5.1. | [Inventory](evidence/inventory.csv) |
| 12 | 2026-12-27 | Temirlan Yermukhan with Claude | Ran the repeat-run test for `demo02` on both VMs (PASS) and compared the live inventory with the VirtualBox settings. | [Evidence](evidence/README.md), [screenshot](evidence/test-demo02-pass.png), [live CSV](evidence/inventory-live.csv) |
| 12 | 2026-12-27 | Temirlan Yermukhan | Created `bilim-demo03` on Windows and Ubuntu. As `bilim-demo02`, created a file in its own Windows folder and confirmed that both systems denied access to the contents of the `bilim-demo03` folder. | [Onboarding](evidence/m2-onboarding-demo03.png), [Windows](evidence/m2-windows-access-check.png), [Ubuntu](evidence/m2-ubuntu-access-check.png) |
| 12 | 2026-12-27 | Tamerlan Issayev with Claude | Added the access check review. Claude reviewed the screenshots and compared both inventory files. | [Evidence](evidence/README.md) |
| 12 | 2026-12-27 | Temirlan Yermukhan with AI assistance | Compiled the hardware standard from the supplied draft. Codex checked eight vendor listings, recalculated the total and drafted the selection rationale. | [Hardware standard](docs/hardware-standard.md) |
| 12 | 2026-12-27 | Daiana Imanbayeva | Checked the vendor links and reviewed the equipment explanations drafted with Claude. | [Hardware standard](docs/hardware-standard.md) |

## Preliminary checks on 15 December

- The Ubuntu inventory ran on the actual lab server. The combined CSV was tested twice with the physical Windows host and the Ubuntu guest, including Windows PowerShell 5.1. The temporary report was discarded.
- Onboarding was exercised twice with simulated account operations. The tests checked the repeat path without creating users on the physical PC.
- Two successive VirtualBox inventory runs each produced two rows. The combined disk capacities matched the attached disks (65 GiB for Windows, 28 GiB for Ubuntu).
- Lab acceptance was pending on 15 December. It was completed on 27 December, as described below.

## Lab acceptance on 27 December

- Claude started `Test-BilimEmployee.ps1` for `demo02` in `win11`. A team member entered the passwords. The test ended with PASS: the Windows SID and Ubuntu UID did not change on the second run. The account already existed before this test.
- The live inventory has two rows. Disk capacities match the VirtualBox settings (65 GiB for Windows, 28 GiB for Ubuntu). The memory visible to each OS is lower than the allocated memory (7.98 of 8 GiB for Windows, 1.6 of 2 GiB for Ubuntu).

## Follow-up checks on 27 December

Codex tightened the Windows folder test after the recorded demo. In PowerShell 5.1 the new check accepted the intended rules and rejected six simulated errors, including an extra user and excessive employee rights. The original screenshot covers the earlier test. The stricter check still needs a live run. Two VirtualBox inventory runs matched the saved report.

### Onboarding and inventory changes

Temirlan proposed serializing the Windows workflow, treating new and locked accounts separately and reporting vCPU counts. Codex implemented those changes and a cleanup warning, then ran these checks.

- Two PowerShell 5.1 processes ran simulated work sequentially under the same mutex. An exception released the lock.
- On Ubuntu, simulated account commands covered a new user and existing users with statuses P, L, NP and unknown. Only a new user reached the password prompt. Simulated cleanup failures warned and preserved exit codes 0 and 7.
- Two [VirtualBox reports](evidence/inventory.csv) showed 4 vCPUs for win11 and 2 for Ubuntu. A separate integration check used the physical Windows host and Ubuntu over SSH. Ubuntu reported 2 online processors.
- The revised workflow still needs a two-guest run. Capture a fresh repeat test and regenerate the live CSV from win11. Earlier screenshots and the saved live CSV document the previous version.
