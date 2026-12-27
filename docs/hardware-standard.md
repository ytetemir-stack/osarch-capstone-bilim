# Bilim Coding School hardware standard

Recommended equipment for one classroom of 15 student PCs, one teacher PC, two office PCs and one Ubuntu submission server. All prices are in Kazakhstani tenge (KZT) from stores in Kazakhstan. The date of each price check is in the tables. The equipment subtotal is **8 896 207 KZT**.

## Workloads and minimum specifications

| Role | Quantity | CPU, RAM, disk and OS | Why these specifications fit |
| --- | ---: | --- | --- |
| Student workstation | 15 | 6-core Intel Core i5-12400, 16 GB DDR4, 512 GB NVMe SSD, Windows 11 Pro | An IDE, browser and local program can run together. We chose 16 GB to give them more room than 8 GB. The SSD helps load projects and Windows 11 Pro supports Group Policy for classroom restrictions. |
| Teacher workstation | 1 | Same as the student workstation | The teacher can demonstrate the same software on the same hardware as students. One Windows image makes classroom issues easier to reproduce. |
| Office workstation | 2 | Same as the student workstation | Each employee gets a PC. A cheaper model could handle email and documents, but one model lets us share spare parts and drivers across both rooms. |
| Ubuntu server | 1 | 6-core Intel Core i5-12400, 16 GB DDR4, 512 GB NVMe SSD and 512 GB SATA SSD in a software mirror (RAID 1), Ubuntu Server 26.04 LTS | Students run code locally, so the server mainly receives small files from 15 seats. Mirroring protects against one drive failing. Deletions affect both copies, so separate backups are essential. |

## Server capacity

Assuming 15 students each submit 20 MB per lesson, four lessons a day for 200 days would generate 240 GB a year. The mirror provides at most 512 GB before OS and filesystem overhead. Check actual file sizes after the first month and agree on a retention period with the teacher.

## Local quotes

| Role | Model and exact configuration | Kazakhstan vendor and product link | Checked on (YYYY-MM-DD) | Unit price (KZT) | Qty | Subtotal (KZT) |
| --- | --- | --- | --- | ---: | ---: | ---: |
| Student | Core i5-12400, MSI PRO B760M-E DDR4, 16 GB DDR4-3200 (2x8 GB), 512 GB TeamGroup MP33 PRO NVMe, 450 W, no OS | [Компьютеры здесь (tookz.kz)](https://tookz.kz/pc/sistemnye-bloki-sborka/core-i5-12400-r300-b760m-e-ddr4-16gb-512gb-450w/) | 2026-12-27 | 282 240 | 15 | 4 233 600 |
| Teacher | Same system unit as Student | [Компьютеры здесь (tookz.kz)](https://tookz.kz/pc/sistemnye-bloki-sborka/core-i5-12400-r300-b760m-e-ddr4-16gb-512gb-450w/) | 2026-12-27 | 282 240 | 1 | 282 240 |
| Office | Same system unit as Student | [Компьютеры здесь (tookz.kz)](https://tookz.kz/pc/sistemnye-bloki-sborka/core-i5-12400-r300-b760m-e-ddr4-16gb-512gb-450w/) | 2026-12-27 | 282 240 | 2 | 564 480 |
| Server | Same system unit as Student, plus a TeamGroup GX2 512 GB 2.5" SATA SSD (T253X2512G0C101) for the mirror | [System unit](https://tookz.kz/pc/sistemnye-bloki-sborka/core-i5-12400-r300-b760m-e-ddr4-16gb-512gb-450w/), [SSD](https://tookz.kz/component/ssd/ssd-teamgroup-gx2-t253x2512g0c101-512gb/) (tookz.kz) | 2026-12-27 | 325 394 | 1 | 325 394 |

The system units are sold **without monitors, keyboards, mice or Windows licences**. Those are listed below.

## Additional required purchases

| Item | Model | Vendor and product link | Checked on (YYYY-MM-DD) | Unit price (KZT) | Qty | Subtotal (KZT) |
| --- | --- | --- | --- | ---: | ---: | ---: |
| Windows licence | Microsoft Windows 11 Professional 64-bit, electronic key (ESD) | [Technodom](https://www.technodom.kz/p/win-pro-11-64-bit-all-lng-pk-lic-online-dwnld-nr-esd-259650) | 2026-12-27 | 134 990 | 18 | 2 429 820 |
| Monitor | Xiaomi A24i, 23.8" IPS, 1920x1080, 100 Hz, HDMI and DisplayPort | [Technodom](https://www.technodom.kz/p/monitor-24-xiaomi-a24i-1920x1080-16-9-ips-100gts-hdmi-dp-black-287894) | 2026-12-27 | 45 990 | 18 | 827 820 |
| Keyboard and mouse | Logitech MK120 wired set (920-002561) | [Satu.kz, seller Next IT Kazakhstan](https://satu.kz/p130293424-logitech-mk120-komplekt.html) | 2026-12-27 | 8 339 | 18 | 150 102 |
| Network switch | TP-Link TL-SG1024D, 24 x 1 Gbit/s, unmanaged | [Компьютеры здесь (tookz.kz)](https://tookz.kz/lan-ats/switch-hub/kommutator-tp-link-tl-sg1024d/) | 2026-12-27 | 55 163 | 1 | 55 163 |
| UPS for the server | APC Easy UPS BV650I-GR, 650 VA, 230 V | [Satu.kz, seller HT-Telecom](https://satu.kz/p58494650-bv650i-apc-easy.html) | 2026-12-27 | 27 588 | 1 | 27 588 |

Windows licences, monitors and keyboard sets cover the 18 Windows PCs. The server runs without its own monitor. The 24-port switch connects 18 PCs, the server and the router, leaving four spare ports.

**Outside this estimate** — Budget separately for 20 Ethernet connections, a router and a backup destination if the school cannot reuse existing infrastructure. Measure cable runs before pricing them.

## Total

| Group | Subtotal (KZT) |
| --- | ---: |
| System units (19) | 5 362 560 |
| Extra server SSD | 43 154 |
| Windows 11 Pro licences (18) | 2 429 820 |
| Monitors (18) | 827 820 |
| Keyboard and mouse sets (18) | 150 102 |
| Network switch | 55 163 |
| Server UPS | 27 588 |
| **Total** | **8 896 207** |

## Alternative considered

- **Option** — a dedicated server, the [HPE ProLiant MicroServer Gen10 Plus v2 (P54654-421)](https://tookz.kz/servers/server/hpe-p54654-421/), listed at 641 009 KZT on tookz.kz on 2026-12-27.
- **Reason for choosing the PC** — The HPE was out of stock and its listed price was 315 615 KZT above the proposed mirrored PC. For one classroom, the PC also has the advantage of sharing replacement parts with workstations.
- **When to switch** — Reconsider dedicated hardware if several classes upload at once or the school needs remote management during an OS failure. Compare storage and recovery options before purchasing.

## Open questions

- Microsoft has academic licensing for schools. If the school qualifies, licences may cost less than the retail keys above.
- Confirm bulk availability and the monitor price for all 18 units before ordering.
- The keyboard layout needs to be confirmed with the seller (Russian and Kazakh letters).
