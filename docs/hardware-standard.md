# Bilim Coding School hardware standard

Recommended equipment for one classroom of 15 student PCs, one teacher PC, two office PCs and one Ubuntu submission server. All prices are in Kazakhstani tenge (KZT) from stores in Kazakhstan. The date of each price check is in the tables. The equipment subtotal is **8 896 207 KZT**.

## Workloads and minimum specifications

| Role | Quantity | CPU, RAM, disk and OS | Why these specifications fit |
| --- | ---: | --- | --- |
| Student workstation | 15 | 6-core Intel Core i5-12400, 16 GB DDR4, 512 GB NVMe SSD, Windows 11 Pro | To keep costs down across 15 PCs, we chose a mid-range six-core i5 and 16 GB of RAM so students can run code while keeping their IDE and browser open. The 512 GB SSD has room for course software and projects and loads local files quickly. Windows 11 Pro lets us use Local Group Policy to restrict changes to classroom settings. |
| Teacher workstation | 1 | Same as the student workstation | The teacher runs the same coding exercises as the class, so we saw no reason to pay for a faster PC. With matching hardware and software versions, students can repeat a demonstration under the same conditions. Using one model also saves maintenance time because we can use the same drivers and troubleshooting steps across the classroom. |
| Office workstation | 2 | Same as the student workstation | A cheaper PC could handle today's office tasks, but the Core i5 and 16 GB of RAM leave room for more demanding software over the life of the PCs. Using one model lets the school move computers between the office and classrooms as needs change. Sharing spare parts and maintenance procedures could also lower support costs. |
| Ubuntu server | 1 | 6-core Intel Core i5-12400, 16 GB DDR4, 512 GB NVMe SSD and 512 GB SATA SSD in a software mirror (RAID 1), Ubuntu Server 26.04 LTS | Students run code on their own PCs, so we expect the i5 and 16 GB of RAM to handle account management, network services and file submissions from one class of 15. RAID 1 keeps a copy on the surviving SSD if one drive fails. Accidental deletions affect both drives, so we still need separate backups. Ubuntu Server offers long-term support without an OS licence fee and works with the SSH and Bash tools we tested in our lab. |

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
- **Reason for choosing the PC** — At 325 394 KZT, the desktop with mirrored storage costs 315 615 KZT (49.2%) less than the HPE's listed price. The HPE was out of stock on 27 December, so we used its price for comparison only. Given the school's limited budget and the modest workload of one 15-seat class, we could not justify the extra cost. Using the same PC model throughout the school also simplifies repairs because the machines share spare parts.
- **When to switch** — As enrolment grows and more classes submit work at the same time, track upload times, free disk space and service interruptions. We would switch to a dedicated server if the PC could no longer meet the school's needs for performance, storage or uptime and upgrading it could no longer meet those needs at a reasonable cost.

## Open questions

- Microsoft has academic licensing for schools. If the school qualifies, licences may cost less than the retail keys above.
- Confirm that Technodom can supply all 18 monitors at the promotional price of 45 990 KZT each. At the previous listed price of 66 990 KZT, the monitors would cost 1 205 820 KZT in total, raising the equipment budget by 378 000 KZT to 9 274 207 KZT.
- The keyboard layout needs to be confirmed with the seller (Russian and Kazakh letters).
