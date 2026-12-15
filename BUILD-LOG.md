# Bilim Coding School build log

The entries describe completed work. Planned assignments are listed in the README.

| Week | Date | Member | Work and evidence | Reference |
| --- | --- | --- | --- | --- |
| 10 | 2026-12-13 | Temirlan Yermukhan | Documented the VM network and design choices, ran the two ping checks and captured the screenshots. | `b5c57cf`, `43db7e7`, `a951892` |
| 10 | 2026-12-13 | Tamerlan Issayev | Compared screenshots with the connectivity table and explained what ping verifies. | `c653235`, `01eabf7` |
| 10 | 2026-12-13 | Daiana Imanbayeva | Separated completed connectivity checks from future classroom tests. | `1e78b22` |
| 11 | 2026-12-15 | Temirlan Yermukhan with ChatGPT | Prepared the M2 technical draft with AI assistance. ChatGPT ran the preliminary checks described below. | [M2 scripts](scripts/) |

## Preliminary checks on 15 December

- The Ubuntu inventory ran on the actual lab server. The combined CSV was tested twice with the physical Windows host and the Ubuntu guest, including Windows PowerShell 5.1. The temporary report was discarded.
- Onboarding was exercised twice with simulated account operations. The tests checked the repeat path without creating users on the physical PC.
- Pending lab acceptance: create a staff account on both guests, verify a second run and collect the final two-VM inventory. Add the test date, actual operator, results and evidence links after the test.
