<!-- SPDX-License-Identifier: MIT -->

<a href="../../scheduling/CA7-JOB-NETWORK.md"><img src="../images/ui/hero-schedule.svg" width="100%" alt="Open the schedule"></a>

# CA 7 and CA 11

Nobody starts these jobs by hand at 23:30. In a bank, **CA 7** decides what runs and when, and **CA 11** cleans up so a failed job can start again.

Both need a licence, so here they are **described, not run**. The ideas are practised with what z/OS already has.

| It failed at | Start again from | Clean up first |
|---|---|---|
| The sort | The beginning | Nothing |
| The interest step, crashed | The interest step | Nothing |
| The interest step, bad return code | The interest step | **Delete its two output files** |

Miss that last one, and the restart fails as well.

<p align="right"><a href="../../README.md"><img src="../images/ui/button-home.svg" height="48" alt="Back to the front page"></a></p>

## Open it

- [The schedule](../../scheduling/CA7-JOB-NETWORK.md)
- [The restart runbook](../../scheduling/CA11-RESTART-RUNBOOK.md)
- [The restart job](../../src/jcl/MPRESTRT.jcl)

---

[Front page](../../README.md) · [Back: ServiceNow](servicenow.md)
