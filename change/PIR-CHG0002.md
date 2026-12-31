# Post-implementation review: INC0001 / CHG0001 / CHG0002

**Summary:** A new batch program went into production without checking that its number fields hold numbers. On its first night with real data, one account arrived with a blank balance. The program recorded it as 0.00 and ended with return code 4, the same as a normal night. An emergency change added the missing check.

The plan expected a crash (S0C7). There was none, so nothing would have stopped the jobs that follow.

## Timeline (23 November 2026, from the job logs)

| Time | Event |
|---|---|
| 21:39:02 | First production run: 10 read, **9 accepted**, 1 rejected ([JOB06297](../evidence/auto-run/MPSTREAM-JOB06297.txt)) |
| 21:39:45 | v1.1 compiled in DEV ([JOB06300](../evidence/auto-run/MPCOMPL-JOB06300.txt)) |
| 21:40:06 | Emergency test in QA passes ([JOB06303](../evidence/auto-run/MPPATCMP-JOB06303.txt)) |
| 21:40:12 | v1.1 promoted to PROD ([JOB06304](../evidence/auto-run/MPPROMOT-JOB06304.txt)) |
| 21:40:21 | Production rerun: 8 accepted, **2 rejected** ([JOB06305](../evidence/auto-run/MPSTREAM-JOB06305.txt)) |
| 21:40:27 | Production report matches the signed-off answer ([JOB06306](../evidence/auto-run/MPPATCMP-JOB06306.txt)) |

The jobs were submitted by a script, one after another, so these times show the order of the work and not how long people would need. Approval in ServiceNow is still to be recorded.

## What went well

- The step that saves the old version made it possible to go back at every point, and the way back was tried in QA.
- The fix was tested on a copy of the very file that caused the trouble.

## What did not

- The return code and the totals both looked normal. The only sign was the count: 9 accepted, when 8 are good.
- The message monitor in the [Ops Automation Lab](https://github.com/jamierowe15/zos-ops-automation-lab) classed the run as return code 4, worth a note and no more.

## What to improve, and actions

| # | Action | Owner |
|---|---|---|
| 1 | Add a blank or non-numeric case to every test file for programs that read number fields | HOST Delivery |
| 2 | Add "field-level input checks reviewed" to the change checklist | Change coordinator |
| 3 | Ask the owner of the feed to check the balance before sending | Data owner |
| 4 | Compare the first production report with an expected result, not only the return code | HOST Delivery |
| 5 | Review CHG0002 at the next full CAB | Change manager |
