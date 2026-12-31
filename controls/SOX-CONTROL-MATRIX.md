<a href="../docs/tour/prove.md"><img src="../docs/images/ui/hero-audit.svg" width="100%" alt="Back to the story"></a>

# SOX-style IT general controls: what this lab demonstrates

Banks are audited on IT general controls (ITGCs) for systems that feed financial reporting. External auditors test these every year, and change management is one of the main areas. The lab practises the change-management and operations controls. Each control is listed with the proof that exists today, and what is still missing.

| # | Control | How the lab meets it | Proof | Status |
|---|---|---|---|---|
| C1 | Every production change is approved **before** it is made | CHG0001 is approved before MPPROMOT to PROD | [The change, written](../change/CHG0001-normal-change.md) | **Still to do:** approval in ServiceNow |
| C2 | Nobody approves their own change | One person does the work, two others approve | [The roles](../change/SERVICENOW-PDI-SETUP.md) | **Still to do:** approval by another user |
| C3 | Changes are **tested** before production | The report is compared with a signed-off answer in QA | [JOB06292](../evidence/auto-run/MPPATCMP-JOB06292.txt), [JOB06303](../evidence/auto-run/MPPATCMP-JOB06303.txt) | Done |
| C4 | Production gets the **same build** that was tested | Compiled only in DEV, then copied | [JOB06293](../evidence/auto-run/MPPROMOT-JOB06293.txt), and [fingerprints on GitHub](https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml) | Done |
| C5 | A **way back** exists and has been tried | The old version is saved first, and restored in a drill | [JOB06310](../evidence/auto-run/MPBACKOT-JOB06310.txt), [JOB06312](../evidence/auto-run/MPPATCMP-JOB06312.txt) | Done |
| C6 | Emergency changes are approved, and **reviewed afterwards** | CHG0002, then a review | [The review](../change/PIR-CHG0002.md) | Review done. **Still to do:** the approval |
| C7 | Failures are tracked as incidents | INC0001, linked to the change that caused it | [The incident, written](../change/INC0001-s0c7-abend.md) | **Still to do:** enter it in ServiceNow |
| C8 | Results are complete and correct | The COBOL totals are worked out again in SQL | [JOB06305](../evidence/auto-run/MPSTREAM-JOB06305.txt), and [Db2 on GitHub](https://github.com/jamierowe15/maple-host-release-lab/actions/workflows/release-night.yml) | Done |

---

[Front page](../README.md) · [The evidence log](EVIDENCE-LOG.md)
