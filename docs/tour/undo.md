<!-- SPDX-License-Identifier: MIT -->

<a href="../../src/jcl/MPBACKOT.jcl"><img src="../images/ui/hero-undo.svg" width="100%" alt="Open the job"></a>

# Undo it on purpose

Everybody has a plan to go back. Very few have tried it.

So QA is put back to version 1.0, on purpose, on a good day.

1. Restore the saved copy.
2. Run the job.
3. Compare with the version 1.0 answer. **It matches.**
4. Move 1.1 up again.

On the mainframe, going back and proving it took 16 seconds.

<details>
<summary><b>How do you know it is really the old version, and not the new one still sitting there?</b></summary>
<br>

Give it the bad record. Version 1.0 lets it in, and version 1.1 refuses it. The Linux run checks exactly that.

</details>

<p align="right"><a href="prove.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: Prove it"></a></p>

<p align="right"><a href="prove.md">Prove it</a></p>

## Open it

- [The backout job](../../src/jcl/MPBACKOT.jcl)
- [Going back, from the mainframe](../../evidence/auto-run/MPBACKOT-JOB06310.txt)
- [The proof](../../evidence/auto-run/MPPATCMP-JOB06312.txt)

---

[Front page](../../README.md) · [Back: Fix it fast](fix.md)
