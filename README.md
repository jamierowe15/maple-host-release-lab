<a href="docs/tour/build.md"><img src="docs/images/banner.svg" alt="Maple Host Release Lab. One mainframe release, from build to backout. The job said OK. Was it?" width="100%"></a>

<p align="center">
  <a href="docs/tour/build.md"><img alt="Live the night" src="docs/images/ui/button-night.svg" height="52"></a>
  <a href="evidence/auto-run/AUTO-RUN-SUMMARY.md"><img alt="Read the real logs" src="docs/images/ui/button-logs.svg" height="52"></a>
  <a href="https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml"><img alt="See it run" src="docs/images/ui/button-run.svg" height="52"></a>
</p>

<p align="center">
  <a href="docs/built-with/zos.md"><img alt="IBM z/OS" src="docs/images/ui/pill-zos.svg" height="34"></a>
  <a href="docs/built-with/cobol.md"><img alt="COBOL" src="docs/images/ui/pill-cobol.svg" height="34"></a>
  <a href="docs/built-with/jcl.md"><img alt="JCL" src="docs/images/ui/pill-jcl.svg" height="34"></a>
  <a href="docs/built-with/db2.md"><img alt="Db2" src="docs/images/ui/pill-db2.svg" height="34"></a>
  <a href="docs/built-with/servicenow.md"><img alt="ServiceNow" src="docs/images/ui/pill-servicenow.svg" height="34"></a>
  <a href="docs/built-with/schedule.md"><img alt="CA 7 and CA 11" src="docs/images/ui/pill-schedule.svg" height="34"></a>
  <a href="LICENSE"><img alt="MIT license" src="docs/images/ui/pill-license.svg" height="34"></a>
</p>

<p align="center">
  <a href="https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml"><img alt="Release night status" src="https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml/badge.svg?branch=main"></a>
  <a href="https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/cobol-build.yml"><img alt="cobol-build status" src="https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/cobol-build.yml/badge.svg?branch=main"></a>
</p>

## <a href="docs/tour/night.md"><img src="docs/images/ui/head-story.svg" width="38" align="center" alt=""></a> This report is wrong

It comes from a real mainframe, on its first night with real data. The job ended normally, and the totals add up.

<a href="docs/tour/night.md"><img src="docs/images/report.svg" width="100%" alt="The report from the first production night. Ten records read, nine accepted, one rejected, total balance 639,353.84."></a>

**Can you find the mistake before the bank opens?**

<p align="center">
  <a href="docs/tour/build.md"><img alt="Live the night" src="docs/images/ui/button-night.svg" height="52"></a>
</p>

**Maple Host Release** follows one COBOL program through everything a bank would put it through: built, tested, approved, released at night, found to be wrong, fixed as an emergency, and backed out to prove it can be. The jobs ran on real IBM z/OS, and the whole night is played again on GitHub on every push.

*Maple is a made-up bank. No real accounts or bank systems are involved.*

## <a href="docs/tour/build.md"><img src="docs/images/ui/head-inside.svg" width="38" align="center" alt=""></a> Look inside

<table>
<tr>
<td width="25%" align="center" valign="top"><a href="docs/tour/build.md"><img src="docs/images/ui/tile-build.svg" width="160" alt="Build it"></a><br>Once, and never again</td>
<td width="25%" align="center" valign="top"><a href="docs/tour/test.md"><img src="docs/images/ui/tile-test.svg" width="160" alt="Test it"></a><br>It passes. Is that enough?</td>
<td width="25%" align="center" valign="top"><a href="docs/tour/approve.md"><img src="docs/images/ui/tile-approve.svg" width="160" alt="Ask first"></a><br>When do you give up and go back?</td>
<td width="25%" align="center" valign="top"><a href="docs/tour/release.md"><img src="docs/images/ui/tile-release.svg" width="160" alt="Release it"></a><br>At one in the morning</td>
</tr>
<tr>
<td width="25%" align="center" valign="top"><a href="docs/tour/night.md"><img src="docs/images/ui/tile-night.svg" width="160" alt="The bad night"></a><br>Nothing failed. It was still wrong</td>
<td width="25%" align="center" valign="top"><a href="docs/tour/fix.md"><img src="docs/images/ui/tile-fix.svg" width="160" alt="Fix it fast"></a><br>One question nobody had asked</td>
<td width="25%" align="center" valign="top"><a href="docs/tour/undo.md"><img src="docs/images/ui/tile-undo.svg" width="160" alt="Undo it"></a><br>On purpose, on a good day</td>
<td width="25%" align="center" valign="top"><a href="docs/tour/prove.md"><img src="docs/images/ui/tile-prove.svg" width="160" alt="Prove it"></a><br>What would you show an auditor?</td>
</tr>
</table>

## <a href="docs/tour/night.md"><img src="docs/images/ui/head-twist.svg" width="38" align="center" alt=""></a> Forty billion dollars

The same program was given the same bad record on two machines.

| | Total balance | Did it stop? |
|---|--:|---|
| The right answer | 639,353.84 | |
| IBM z/OS | 639,353.84, with one account wrongly at zero | No |
| Linux | **40,737,734,869.84** | No |

One hides the mistake, the other makes it enormous, and both report the same return code. [See what gives it away](docs/tour/night.md)

## <a href="https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml"><img src="docs/images/ui/head-try.svg" width="38" align="center" alt=""></a> Try it

<p align="center">
  <a href="docs/tour/build.md"><img alt="Live the night" src="docs/images/ui/try-night.svg" width="49%"></a>
  <a href="evidence/auto-run/AUTO-RUN-SUMMARY.md"><img alt="Read the real logs" src="docs/images/ui/try-logs.svg" width="49%"></a>
  <a href="https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml"><img alt="See it run on GitHub" src="docs/images/ui/try-runs.svg" width="49%"></a>
  <a href="controls/SOX-CONTROL-MATRIX.md"><img alt="Be the auditor" src="docs/images/ui/try-audit.svg" width="49%"></a>
  <a href="scheduling/CA11-RESTART-RUNBOOK.md"><img alt="Restart a failed job" src="docs/images/ui/try-restart.svg" width="49%"></a>
  <a href="LAB-GUIDE.md"><img alt="Do it yourself" src="docs/images/ui/try-guide.svg" width="49%"></a>
</p>

## <a href="docs/tour/release.md"><img src="docs/images/ui/head-fits.svg" width="38" align="center" alt=""></a> How it fits together

```mermaid
flowchart LR
  A["Build v1.0"] --> B["Test"] --> D["Release"] --> E{"First night"}
  E -->|9 accepted, not 8| F["Incident"] --> G["Fix v1.1"] --> H["Test again"] --> I["Release<br/>and rerun"] --> K["Review"]
  I -.-> U["Back out,<br/>on purpose"]
  classDef a fill:#9cc9f5,stroke:#3f7dc2,color:#0c2f5c
  classDef b fill:#c0b8f4,stroke:#7066c6,color:#281e66
  classDef c fill:#9ddcbd,stroke:#3f9c74,color:#0b412b
  classDef d fill:#f8b0a0,stroke:#cd6650,color:#5b1c10
  classDef e fill:#fac39b,stroke:#d57b46,color:#592709
  class A,G a
  class B,H,D,I c
  class E e
  class F d
  class K,U b
```

## <a href="controls/EVIDENCE-LOG.md"><img src="docs/images/ui/head-honest.svg" width="38" align="center" alt=""></a> What is real, and what is not

| | |
|---|---|
| **Ran on a real mainframe** | Compiling, the nightly job, the tests, three moves to QA and two to production, the backout ([20 logs](evidence/auto-run/AUTO-RUN-SUMMARY.md)) |
| **Runs on GitHub, every push** | The same night with GnuCOBOL, the restart from the third step, the totals on real Db2 ([latest runs](https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml)) |
| **Written, not entered yet** | The ServiceNow changes and incident ([records](change)) |
| **Described only** | CA 7, CA 11 and Endevor, which need a licence. Short notes on [IMS](ops/IMS-PRIMER.md), [NonStop](ops/TANDEM-PRIMER.md) and [networks](ops/NETWORK-TOUCHPOINTS.md) |

The night was planned as a crash, the well-known S0C7. On this mainframe it did not crash, and what happened instead is the better story.

## <a href="scripts/release-night.sh"><img src="docs/images/ui/head-run.svg" width="38" align="center" alt=""></a> Run it yourself

The whole night, on Ubuntu or in WSL:

```bash
sudo apt-get install gnucobol4
bash scripts/release-night.sh
```

It takes a few seconds and checks 15 things. For the mainframe version, follow the [five-day guide](LAB-GUIDE.md).

<details>
<summary><b>What is in each folder</b></summary>
<br>

| | |
|---|---|
| [`src/`](src) | The COBOL program and eight jobs |
| [`data/`](data) | The accounts, and the signed-off answers |
| [`change/`](change) | The changes, the incident and the review |
| [`controls/`](controls) | What an auditor would ask, and the proof |
| [`evidence/`](evidence) | Logs from the mainframe |
| [`scheduling/`](scheduling), [`endevor/`](endevor) | How a bank would schedule and move it |
| [`db2/`](db2) | The second opinion on the totals |
| [`scripts/`](scripts) | The Linux version |
| [`docs/tour/`](docs/tour) | The story, in eight stops |

</details>

## <a href="LAB-GUIDE.md"><img src="docs/images/ui/head-more.svg" width="38" align="center" alt=""></a> Read more

- [The five-day guide](LAB-GUIDE.md), if you want to do it on a mainframe yourself
- [Maple Ops Automation Lab](https://github.com/jamierowe15/zos-ops-automation-lab), which watches for messages from jobs like this one
- [Discovery Bay Patch Lab](https://github.com/jamierowe15/discovery-bay-patch-lab), the same care applied to Linux servers

**Next:** enter the changes and the incident in ServiceNow, with a different person approving.

[MIT](LICENSE) © 2026 Jamie Rowe. CA 7, CA 11, Endevor, Db2, IMS, z/OS and ServiceNow are trademarks of their owners.

<!-- SPDX-License-Identifier: MIT -->
