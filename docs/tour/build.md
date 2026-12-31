<!-- SPDX-License-Identifier: MIT -->

<a href="../../src/cobol/MPINTCLC.cbl"><img src="../images/ui/hero-build.svg" width="100%" alt="Open the program"></a>

# Build it once

Every night, a bank works out one day of interest for each account. That is all this program does.

`balance x rate / 100 / 365`

It reads the accounts, turns away the bad ones with a reason, writes a report, and adds up the totals. Account `1000100009` has the type `XX`, which does not exist, so it is refused.

It is compiled in **DEV**, and never again. What gets tested is exactly what goes live.

<details>
<summary><b>How much does 500,000.00 earn in a day at 4%?</b></summary>
<br>

**54.79**. That one account brings in most of the 65.54 total. Four of the eight accounts earn nothing at all after rounding.

</details>

<p align="right"><a href="test.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: Test it"></a></p>

<p align="right"><a href="test.md">Test it</a></p>

## Open it

- [The program](../../src/cobol/MPINTCLC.cbl)
- [The compile job](../../src/jcl/MPCOMPL.jcl)
- [The real compile log](../../evidence/auto-run/MPCOMPL-JOB06287.txt)

---

[Front page](../../README.md)
