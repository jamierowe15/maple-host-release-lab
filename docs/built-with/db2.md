<!-- SPDX-License-Identifier: MIT -->

<a href="../../db2/03_reconcile.sql"><img src="../images/ui/hero-db2.svg" width="100%" alt="Open the query"></a>

# Db2

If one program says the total is 639,353.84, ask someone else.

Three small SQL files load the same accounts into **a real Db2** and add them up again, without looking at the COBOL report.

| | Accepted | Balance | Interest |
|---|--:|--:|--:|
| COBOL | 8 | 639,353.84 | 65.54 |
| Db2 | 8 | 639,353.84 | 65.54 |

This runs on GitHub on every push, with IBM's free Db2 Community Edition. It has not been run on Db2 for z/OS.

<p align="right"><a href="servicenow.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: ServiceNow"></a></p>

<p align="right"><a href="servicenow.md">ServiceNow</a></p>

## Open it

- [The query](../../db2/03_reconcile.sql)
- [How it is run](../../db2/reconcile.sh)
- [The latest run](https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml)

---

[Front page](../../README.md) · [Back: JCL](jcl.md)
