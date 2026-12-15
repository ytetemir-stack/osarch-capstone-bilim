# Bilim Coding School build log

The entries describe completed work. Planned assignments are listed in the README.

| Week | Date | Member | Work and evidence | Reference |
| --- | --- | --- | --- | --- |
| 10 | 2026-12-13 | Temirlan Yermukhan | Documented the VM network and design choices, ran the two ping checks and captured the screenshots. | `b5c57cf`, `43db7e7`, `a951892` |
| 10 | 2026-12-13 | Tamerlan Issayev | Compared screenshots with the connectivity table and explained what ping verifies. | `c653235`, `01eabf7` |
| 10 | 2026-12-13 | Daiana Imanbayeva | Separated completed connectivity checks from future classroom tests. | `1e78b22` |
| 11 | 2026-12-15 | Temirlan Yermukhan with ChatGPT | Prepared the M2 technical draft with AI assistance. ChatGPT ran the preliminary checks described below. | `56fe637` |
| 11 | 2026-12-15 | Temirlan Yermukhan with ChatGPT | Added an automated repeat-run check and collected the two VM configurations with PowerShell 5.1. | [Inventory](evidence/inventory.csv) |

## Preliminary checks on 15 December

- The Ubuntu inventory ran on the actual lab server. The combined CSV was tested twice with the physical Windows host and the Ubuntu guest, including Windows PowerShell 5.1. The temporary report was discarded.
- Onboarding was exercised twice with simulated account operations. The tests checked the repeat path without creating users on the physical PC.
- Two successive VirtualBox inventory runs each produced two rows. The combined disk capacities matched the attached disks (65 GiB for Windows, 28 GiB for Ubuntu).
- Pending lab acceptance: run the employee test on both guests and compare the live inventory with the allocated hardware. Add the test date, actual operator, results and evidence links after the test.
