<!-- SPDX-License-Identifier: MIT -->

<a href="../../evidence/auto-run/MPSTREAM-JOB06297.txt"><img src="../images/ui/hero-night.svg" width="100%" alt="Open the real log"></a>

# The bad night

First night with real data. The job ends normally. The return code is 4, the same as every test run.

<a href="../../evidence/auto-run/MPSTREAM-JOB06297.txt"><img src="../images/report-found.svg" width="100%" alt="The report of the first production night, with the last account highlighted"></a>

Account `1000100010` arrived with **no balance at all**. Blank. The program should have refused it. Instead it wrote down 0.00 and carried on.

The totals still add up, because adding nothing changes nothing. The only clue is a count: **9 accepted, when 8 are good.**

<details>
<summary><b>A customer has 80,000 in that account. What do they see?</b></summary>
<br>

No interest for the day, and nobody at the bank has been warned. A crash would have been kinder. At least somebody gets out of bed.

</details>

Now for the strange part. The **same program** with the **same record**, on another machine:

| | Total balance |
|---|--:|
| IBM z/OS | 639,353.84 |
| Linux | **40,737,734,869.84** |

One hid the mistake. The other invented 40 billion dollars. Neither of them stopped.

<p align="right"><a href="fix.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: Fix it fast"></a></p>

<p align="right"><a href="fix.md">Fix it fast</a></p>

## Open it

- [The real log](../../evidence/auto-run/MPSTREAM-JOB06297.txt)
- [The record, on line 5](../../data/PRODDATA.txt)
- [The Linux version, on every push](https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml)
- [The incident](../../change/INC0001-s0c7-abend.md)

---

[Front page](../../README.md) · [Back: Release it](release.md)
