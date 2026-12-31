<!-- SPDX-License-Identifier: MIT -->

<a href="../../src/jcl/MPSTREAM.jcl"><img src="../images/ui/hero-jcl.svg" width="100%" alt="Open the nightly job"></a>

# JCL

On a mainframe, a program does nothing until a job tells it which files to use and what to do if something goes wrong.

| Job | What it does |
|---|---|
| [MPALLOC](../../src/jcl/MPALLOC.jcl) | Makes the libraries |
| [MPLOAD](../../src/jcl/MPLOAD.jcl) | Loads the accounts and the signed-off answers |
| [MPCOMPL](../../src/jcl/MPCOMPL.jcl) | Builds the program |
| [MPSTREAM](../../src/jcl/MPSTREAM.jcl) | The nightly run |
| [MPPATCMP](../../src/jcl/MPPATCMP.jcl) | Compares the report with the right answer |
| [MPPROMOT](../../src/jcl/MPPROMOT.jcl) | Saves the old version, brings in the new one |
| [MPBACKOT](../../src/jcl/MPBACKOT.jcl) | Puts the old version back |
| [MPRESTRT](../../src/jcl/MPRESTRT.jcl) | Starts again from the third step |

<p align="right"><a href="db2.md"><img src="../images/ui/button-next.svg" height="48" alt="Next: Db2"></a></p>

<p align="right"><a href="db2.md">Db2</a></p>

## Open it

- [The nightly job](../../src/jcl/MPSTREAM.jcl)
- [It running for real](../../evidence/auto-run/MPSTREAM-JOB06305.txt)

---

[Front page](../../README.md) · [Back: COBOL](cobol.md)
