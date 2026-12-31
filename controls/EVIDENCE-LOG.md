# Evidence log

What there is to show, and which control it supports. Never commit passwords, or anything from a real employer.

| Proof | Shows | Control |
|---|---|---|
| [MPCOMPL-JOB06287](../evidence/auto-run/MPCOMPL-JOB06287.txt) | v1.0 compiled in DEV | C4 |
| [MPPATCMP-JOB06292](../evidence/auto-run/MPPATCMP-JOB06292.txt) | v1.0 passes its test in QA | C3 |
| [MPPROMOT-JOB06293](../evidence/auto-run/MPPROMOT-JOB06293.txt) | QA to PROD, old version saved first | C4, C5 |
| [MPSTREAM-JOB06297](../evidence/auto-run/MPSTREAM-JOB06297.txt), [screenshot](../evidence/D5-v10-wrong-balance.png) | The bad night: a blank balance accepted as 0.00 | C7 |
| [MPPATCMP-JOB06303](../evidence/auto-run/MPPATCMP-JOB06303.txt) | The fix passes in QA, on the file that failed | C3, C6 |
| [MPPATCMP-JOB06306](../evidence/auto-run/MPPATCMP-JOB06306.txt) | Production is right again | C8 |
| [MPBACKOT-JOB06310](../evidence/auto-run/MPBACKOT-JOB06310.txt), [MPPATCMP-JOB06312](../evidence/auto-run/MPPATCMP-JOB06312.txt) | The backout drill, and the proof that it worked | C5 |
| [Release night on GitHub](https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml) | The same story on Linux, and the totals on real Db2 | C3, C4, C5, C8 |

**Still missing:** the ServiceNow approvals and closure (C1, C2, C6, C7), a hexadecimal view of the bad record in ISPF, and the network check from Day 1 of the guide.

[The controls](SOX-CONTROL-MATRIX.md) · [Front page](../README.md)
