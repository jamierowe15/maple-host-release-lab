<!-- SPDX-License-Identifier: MIT -->

<a href="../../src/jcl/MPPATCMP.jcl"><img src="../images/ui/hero-test.svg" width="100%" alt="Open the test"></a>

# Test it

Somebody signed off the right answer in advance. The test compares tonight's report with it, **line by line**.

| Same input | Result |
|---|---|
| Records accepted | 8 |
| Total balance | 639,353.84 |
| Total interest | 65.54 |
| Differences from the signed-off report | **0** |

Then the same numbers are worked out again in a completely different way, in SQL on Db2. Two methods, one answer.

<details>
<summary><b>The test passed. Is the program ready for real data?</b></summary>
<br>

It passed on the data it was given, and nobody had put a blank balance in that data. Remember this in four stops.

</details>

<p align="right"><a href="approve.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: Ask first"></a></p>

<p align="right"><a href="approve.md">Ask first</a></p>

## Open it

- [The comparison job](../../src/jcl/MPPATCMP.jcl)
- [The pass, from the mainframe](../../evidence/auto-run/MPPATCMP-JOB06292.txt)
- [The signed-off report](../../data/expected/v1.0-TESTDATA/report.txt)
- [The Db2 check](../built-with/db2.md)

---

[Front page](../../README.md) · [Back: Build it once](build.md)
