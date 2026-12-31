<!-- SPDX-License-Identifier: MIT -->

<a href="../../change/CHG0002-emergency-change.md"><img src="../images/ui/hero-fix.svg" width="100%" alt="Open the emergency change"></a>

# Fix it fast

The fix is one question the program never asked: **is this a number?**

```cobol
IF RECORD-VALID AND AR-BALANCE NOT NUMERIC
   SET RECORD-INVALID TO TRUE
   MOVE 'BALANCE NOT NUMERIC' TO WS-REJ-REASON
END-IF
```

It is an emergency, so approval comes from a smaller group and the full review happens afterwards. The **test is not skipped**. It runs in QA, on a copy of the very file that caused the trouble.

| | Before | After |
|---|--:|--:|
| Accepted | 9 | **8** |
| Rejected | 1 | **2** |

<details>
<summary><b>The sort had already finished. Do you have to run the whole night again?</b></summary>
<br>

No. The sorted file is still good, so you can start again from the third step. First check what the failed run left behind, or the restart fails too.

</details>

<p align="right"><a href="undo.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: Undo it on purpose"></a></p>

<p align="right"><a href="undo.md">Undo it on purpose</a></p>

## Open it

- [The emergency change](../../change/CHG0002-emergency-change.md)
- [The emergency test, from the mainframe](../../evidence/auto-run/MPPATCMP-JOB06303.txt)
- [Where to restart](../../scheduling/CA11-RESTART-RUNBOOK.md)
- [The review afterwards](../../change/PIR-CHG0002.md)

---

[Front page](../../README.md) · [Back: The bad night](night.md)
