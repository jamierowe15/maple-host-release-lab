<!-- SPDX-License-Identifier: MIT -->

<a href="../../src/jcl/MPPROMOT.jcl"><img src="../images/ui/hero-release.svg" width="100%" alt="Open the job"></a>

# Release it

One job moves the program up a step. It always does two things, in this order.

1. **Save** what is there now.
2. **Copy** the new version over it.

```mermaid
flowchart LR
  D["DEV"] --> Q["QA"] --> P["PROD"]
  Q -.->|saved first| BQ["Backup of QA"]
  P -.->|saved first| BP["Backup of PROD"]
  classDef a fill:#9cc9f5,stroke:#3f7dc2,color:#0c2f5c
  classDef b fill:#c0b8f4,stroke:#7066c6,color:#281e66
  classDef c fill:#9ddcbd,stroke:#3f9c74,color:#0b412b
  classDef d fill:#f8b0a0,stroke:#cd6650,color:#5b1c10
  classDef e fill:#fac39b,stroke:#d57b46,color:#592709
  class D a
  class Q c
  class P e
  class BQ,BP b
```

Then the test runs once more, this time in production. It passes.

<details>
<summary><b>Why not just compile it again in PROD?</b></summary>
<br>

Then you would be running something nobody has tested. A newer compiler or one different setting is enough to change the result. Build once, move the same thing.

</details>

<p align="right"><a href="night.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: The bad night"></a></p>

<p align="right"><a href="night.md">The bad night</a></p>

## Open it

- [The release job](../../src/jcl/MPPROMOT.jcl)
- [Moving to production, from the mainframe](../../evidence/auto-run/MPPROMOT-JOB06293.txt)
- [How Endevor does the same](../../endevor/PROMOTION-MODEL.md)

---

[Front page](../../README.md) · [Back: Ask first](approve.md)
